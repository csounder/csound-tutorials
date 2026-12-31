// The Library plugin: puts instruments in through the state, also while a note sounds on another thread, and saves them again. library SHELL DIR1 DIR2 ..
#include <clap/clap.h>
#include <dlfcn.h>
#include <algorithm>
#include <atomic>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <filesystem>
#include <fstream>
#include <mutex>
#include <sstream>
#include <string>
#include <thread>
#include <vector>
namespace fs=std::filesystem;
static std::mutex M;static std::vector<clap_event_midi> in_,ev;static int scans=0,dirty=0;
static uint32_t isz(const clap_input_events*){return ev.size();}static const clap_event_header*iget(const clap_input_events*,uint32_t i){return&ev[i].header;}static bool oput(const clap_output_events*,const clap_event_header*){return true;}
static const clap_host_params HP={[](const clap_host*,clap_param_rescan_flags){scans++;},[](const clap_host*,clap_id,clap_param_clear_flags){},[](const clap_host*){}};static const clap_host_state HS={[](const clap_host*){dirty++;}};
static const void*hx(const clap_host*,const char*n){return!strcmp(n,CLAP_EXT_PARAMS)?(const void*)&HP:!strcmp(n,CLAP_EXT_STATE)?(const void*)&HS:nullptr;}static void no(const clap_host*){}
static std::string read(const fs::path&p){std::ifstream f(p,std::ios::binary);std::stringstream s;s<<f.rdbuf();return s.str();}
static std::string state(const char*d){std::vector<std::pair<std::string,std::string>> F;for(auto&x:fs::directory_iterator(d))F.push_back({x.path().filename().string(),read(x.path())});std::sort(F.begin(),F.end());std::string t="drbL1\n"+std::to_string(F.size())+"\n";for(auto&f:F)t+=f.first+"\t"+std::to_string(f.second.size())+"\n";for(auto&f:F)t+=f.second;return t+"drb1\n";}
struct Mem{std::string s;size_t at=0;};static int64_t wr(const clap_ostream*o,const void*b,uint64_t n){((Mem*)o->ctx)->s.append((const char*)b,n);return n;}static int64_t rd(const clap_istream*i,void*b,uint64_t n){auto m=(Mem*)i->ctx;n=std::min<uint64_t>(n,m->s.size()-m->at);memcpy(b,m->s.data()+m->at,n);m->at+=n;return n;}
int main(int c,char**v){void*h=dlopen(v[1],RTLD_NOW);if(!h){puts(dlerror());return 1;}auto e=(const clap_plugin_entry*)dlsym(h,"clap_entry");e->init(v[1]);auto f=(const clap_plugin_factory*)e->get_factory(CLAP_PLUGIN_FACTORY_ID);auto d=f->get_plugin_descriptor(f,0);printf("%s | %s\n",d->id,d->name);clap_host H={CLAP_VERSION_INIT,nullptr,"test","","","1",hx,no,no,no};int bad=0;
 auto mk=[&]{auto p=f->create_plugin(f,&H,d->id);p->init(p);return p;};auto p=mk();auto pa=(const clap_plugin_params*)p->get_extension(p,CLAP_EXT_PARAMS);auto ss=(const clap_plugin_state*)p->get_extension(p,CLAP_EXT_STATE);
 const int N=256;p->activate(p,48000,1,N);std::atomic<bool> stop{false};std::atomic<float> rms{0};std::atomic<int> late{0};
 std::thread au([&]{std::vector<float> L(N),R(N);float*ch[2]={L.data(),R.data()};clap_audio_buffer B{};B.data32=ch;B.channel_count=2;clap_input_events in={nullptr,isz,iget};clap_output_events ou={nullptr,oput};clap_process q{};q.frames_count=N;q.audio_outputs=&B;q.audio_outputs_count=1;q.in_events=&in;q.out_events=&ou;double s=0;auto t=std::chrono::steady_clock::now();
  while(!stop){{std::lock_guard<std::mutex> g(M);ev.swap(in_);in_.clear();}p->process(p,&q);ev.clear();double a=0;for(int i=0;i<N;i++)a+=L[i]*L[i];s=s*.95+.05*a/N;rms=(float)sqrt(s);t+=std::chrono::microseconds(5333);if(std::chrono::steady_clock::now()>t+std::chrono::milliseconds(3))late++;std::this_thread::sleep_until(t);}});
 auto midi=[&](int a,int b,int x){clap_event_midi m{};m.header={sizeof m,0,0,CLAP_EVENT_MIDI,0};m.data[0]=a;m.data[1]=b;m.data[2]=x;std::lock_guard<std::mutex> g(M);in_.push_back(m);};auto wait=[](int ms){std::this_thread::sleep_for(std::chrono::milliseconds(ms));};
 auto load=[&](const clap_plugin*p,const std::string&s){Mem m{s};clap_istream i={&m,rd};auto t=std::chrono::steady_clock::now();bool ok=ss->load(p,&i);printf("  load %s %.0f ms\n",ok?"ok":"NOT",std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-t).count());if(!ok)bad++;};
 printf("%u parameters\n",pa->count(p));for(int k=2;k<c;k++){load(p,state(v[k]));clap_param_info I;pa->get_info(p,0,&I);char t[64];double x;pa->get_value(p,I.id,&x);pa->value_to_text(p,I.id,x,t,64);wait(150);float q=rms;midi(0x90,60,110);wait(700);float n=rms;printf("%s: %s = %s, silence %.4f note %.4f\n",v[k],I.name,t,q,n);if(n<.002)bad++;}
 // swap while notes sound
 std::vector<std::string> S;for(int k=2;k<c;k++)S.push_back(state(v[k]));for(int i=0;i<12;i++){midi(0x90,50+i,100);wait(60);load(p,S[i%S.size()]);}wait(300);midi(0x90,64,110);wait(600);printf("after 12 changes: note %.4f, late blocks %d\n",rms.load(),late.load());if(rms<.002)bad++;
 Mem m;clap_ostream o={&m,wr};ss->save(p,&o);auto p2=mk();load(p2,m.s);clap_param_info A,B;pa->get_info(p,3,&A);pa->get_info(p2,3,&B);p2->activate(p2,44100,1,N);printf("state %zu bytes, %s / %s\n",m.s.size(),A.name,B.name);if(strcmp(A.name,B.name))bad++;p2->deactivate(p2);p2->destroy(p2);
 stop=true;au.join();p->deactivate(p);p->activate(p,96000,1,N);p->deactivate(p);load(p,S[0]);p->destroy(p);Mem j{"drbL1\n2\n../x.csd\t3\ninstrument.txt\t3\nabcabcdrb1\n"};auto p3=mk();clap_istream i={&j,rd};if(ss->load(p3,&i)){puts("BAD STATE WAS TAKEN");bad++;}p3->destroy(p3);printf("rescans %d dirty %d\n%s\n",scans,dirty,bad?"FAILED":"passed");return bad;}
