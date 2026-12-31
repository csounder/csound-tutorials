// The Linux side of the window: starts drb-panel, which lies beside the plugin, and talks with it from a thread of its own
#include "panel.h"
#include <atomic>
#include <cerrno>
#include <csignal>
#include <cstring>
#include <fcntl.h>
#include <poll.h>
#include <spawn.h>
#include <sys/socket.h>
#include <sys/wait.h>
#include <thread>
#include <unistd.h>
extern char**environ;std::string drbHere();
struct Gui{Shared*S;Panel p;int fd=-1;pid_t pid=0;std::thread t;std::atomic<bool> end{false};std::recursive_mutex m;std::vector<std::string> wait;std::mutex wm;std::string in;int w,h;unsigned long parent=0;explicit Gui(Shared*s):S(s),p(s){}
 void put(char k,const std::string&t){std::lock_guard<std::recursive_mutex> l(m);if(fd<0)return;std::string x(1,k);uint32_t n=(uint32_t)t.size();x.append((char*)&n,4);x+=t;size_t i=0;while(i<x.size()&&!end){auto r=send(fd,x.data()+i,x.size()-i,MSG_NOSIGNAL|MSG_DONTWAIT);if(r>0){i+=(size_t)r;continue;}if(r<0&&errno==EINTR)continue;if(r<0&&errno==EAGAIN){pollfd q{fd,POLLOUT,0};if(poll(&q,1,1000)<=0&&++late>8)break;continue;}break;}}
 int late=0;
 bool start(){int s[2];if(socketpair(AF_UNIX,SOCK_STREAM|SOCK_CLOEXEC,0,s))return false;auto here=drbHere();auto exe=here.substr(0,here.find_last_of('/'))+"/drb-panel";std::string a=std::to_string(parent),b=std::to_string(w),c=std::to_string(h);char*av[]={(char*)exe.c_str(),(char*)a.c_str(),(char*)b.c_str(),(char*)c.c_str(),nullptr};
  // dup2 onto the same number would keep the flag that closes it: so one step further away first
  int far=fcntl(s[1],F_DUPFD_CLOEXEC,10);posix_spawn_file_actions_t f;posix_spawn_file_actions_init(&f);posix_spawn_file_actions_adddup2(&f,far,3);posix_spawnattr_t at;posix_spawnattr_init(&at);sigset_t none,all;sigemptyset(&none);sigemptyset(&all);sigaddset(&all,SIGPIPE);sigaddset(&all,SIGCHLD);posix_spawnattr_setsigmask(&at,&none);posix_spawnattr_setsigdefault(&at,&all);posix_spawnattr_setflags(&at,POSIX_SPAWN_SETSIGMASK|POSIX_SPAWN_SETSIGDEF);
  int r=posix_spawn(&pid,exe.c_str(),&f,&at,av,environ);posix_spawn_file_actions_destroy(&f);posix_spawnattr_destroy(&at);close(far);close(s[1]);if(r){close(s[0]);pid=0;return false;}fd=s[0];t=std::thread([this]{run();});return true;}
 void run(){char b[65536];auto due=std::chrono::steady_clock::now();while(!end){pollfd q{fd,POLLIN,0};int ms=(int)std::max<long long>(0,std::chrono::duration_cast<std::chrono::milliseconds>(due-std::chrono::steady_clock::now()).count());int r=poll(&q,1,ms);if(r>0){auto n=recv(fd,b,sizeof b,MSG_DONTWAIT);if(n==0||(n<0&&errno!=EAGAIN&&errno!=EINTR))return;if(n>0)in.append(b,(size_t)n);size_t i=0;while(in.size()-i>=5){uint32_t l;memcpy(&l,in.data()+i+1,4);if(in.size()-i-5<l)break;act(in[i],in.substr(i+5,l));i+=5+l;}in.erase(0,i);}
   if(std::chrono::steady_clock::now()>=due){due=std::chrono::steady_clock::now()+std::chrono::milliseconds(33);std::lock_guard<std::recursive_mutex> l(m);p.tick();}}}
 void act(char k,const std::string&t){if(k=='M'){std::lock_guard<std::recursive_mutex> l(m);p.message(t,false);}else if(k=='A')fprintf(stderr,"DRB_JS %s\n",t.c_str());else if(k=='W'){std::lock_guard<std::recursive_mutex> l(m);put('H',p.html());if(const char*j=getenv("DRB_JS")){std::string js=j;std::thread([this,js]{for(int i=0;i<60&&!end;i++)usleep(100000);if(end)return;put('Q',js);usleep(1500000);if(const char*o=getenv("DRB_SHOT"))if(!end)put('P',o);}).detach();}}}
 void stop(){end=true;if(fd>=0)shutdown(fd,SHUT_RDWR);if(t.joinable())t.join();if(fd>=0)close(fd);fd=-1;if(pid){int st=0;for(int i=0;i<40;i++){if(waitpid(pid,&st,WNOHANG))return;usleep(10000);}kill(pid,SIGKILL);waitpid(pid,&st,0);}}};
void*guiCreate(Shared*S,int w,int h){auto g=new Gui(S);g->w=w;g->h=h;g->p.eval=[g](const std::string&j){g->put('J',j);};
 g->p.open=[](const std::string&u){pid_t c;char*a[]={(char*)"xdg-open",(char*)u.c_str(),nullptr};if(!posix_spawnp(&c,"xdg-open",nullptr,nullptr,a,environ))std::thread([c]{int s;waitpid(c,&s,0);}).detach();};
 g->p.later=[g](std::string j){{std::lock_guard<std::mutex> l(g->wm);g->wait.push_back(std::move(j));}if(g->S->onMain)g->S->onMain();};return g;}
// the main thread: messages that change the instrument
void guiMain(void*x){auto g=(Gui*)x;std::vector<std::string> w;{std::lock_guard<std::mutex> l(g->wm);w.swap(g->wait);}for(auto&j:w){std::lock_guard<std::recursive_mutex> l(g->m);g->p.message(j,true);}}
void guiDestroy(void*x){auto g=(Gui*)x;g->stop();if(g->p.dirty||g->S->ownNew)g->p.keepOwn();delete g;}
void guiSize(void*x,int w,int h){auto g=(Gui*)x;g->w=w;g->h=h;g->put('S',std::to_string(w)+" "+std::to_string(h));}
void guiParent(void*x,void*v){auto g=(Gui*)x;if(g->pid)return;g->parent=(unsigned long)(uintptr_t)v;g->start();}
void guiShow(void*x,bool b){((Gui*)x)->put('V',b?"1":"0");}
