// The shell: a CLAP plugin with Csound inside. Everything that makes it one instrument is in the folder "Instrument"
// of the bundle's Resources (instrument.txt, instrument.csd, panel.html, sound files), so the Library can put any instrument into it.
// clap-wrapper makes the Audio Unit, the VST3 and the standalone app from it.
#include "shell.h"
#include <csound.h>
#ifdef CSOUND7
#define CS7 1
#include <csound_rtaudio.h>
#include <csound_rtmidi.h>
#endif
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <sstream>
#include <algorithm>
#ifdef _WIN32
#include <windows.h>
#else
#include <dlfcn.h>
#endif
#include <thread>
#include <filesystem>
namespace fs=std::filesystem;

static std::shared_ptr<Instrument> BASE; static bool loaded=false;
static clap_plugin_descriptor D; static const char* FEAT[]={CLAP_PLUGIN_FEATURE_INSTRUMENT,CLAP_PLUGIN_FEATURE_SYNTHESIZER,CLAP_PLUGIN_FEATURE_STEREO,nullptr},*FEATFX[]={CLAP_PLUGIN_FEATURE_AUDIO_EFFECT,CLAP_PLUGIN_FEATURE_STEREO,nullptr};
enum{LAT=32}; // an effect hears its input one block of Csound later; every effect gets the same delay, and the host makes up for it

static fs::path U(const std::string&p){return fs::u8path(p);}
static std::string slurp(const std::string&p){std::ifstream f(U(p),std::ios::binary);std::stringstream s;s<<f.rdbuf();return s.str();}
static std::vector<std::string> split(const std::string&s,char c){std::vector<std::string> r;std::string x;for(char q:s){if(q==c){r.push_back(x);x.clear();}else x+=q;}r.push_back(x);return r;}
static uint32_t idOf(const std::string&s){uint32_t h=2166136261u;for(unsigned char c:s)h=(h^c)*16777619u;return h&0x3fffffff;}
static bool exists(const std::string&p){std::ifstream f(U(p));return f.good();}

static void parse(Instrument&I,const std::string&t){std::istringstream f(t);std::string l;
  while(std::getline(f,l)){if(!l.empty()&&l.back()=='\r')l.pop_back();auto q=split(l,'\t');if(q.size()<2)continue;
    if(q[0]=="id")I.id=q[1];else if(q[0]=="name")I.name=q[1];else if(q[0]=="vendor")I.vendor=q[1];else if(q[0]=="version")I.version=q[1];else if(q[0]=="about")I.about=q[1];else if(q[0]=="url")I.url=q[1];else if(q[0]=="stamp")I.stamp=q[1];else if(q[0]=="library")I.lib=true;else if(q[0]=="kind")I.fx=q[1]=="fx";
    else if(q[0]=="p"&&q.size()>=7&&I.p.size()<MOST){Param p;p.ch=q[1];p.module=q[2];p.name=q[3];p.def=std::min(1.,std::max(0.,atof(q[4].c_str())));p.steps=atoi(q[5].c_str());p.text=split(q[6],'|');if(q.size()>7)p.cc=atoi(q[7].c_str());p.id=idOf(p.ch);I.p.push_back(p);}}}
// where the plugin lies, with / between the folders
std::string drbHere(){
#ifdef _WIN32
  HMODULE m=nullptr;wchar_t w[4096]={};GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS|GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,(LPCWSTR)&drbHere,&m);GetModuleFileNameW(m,w,4095);char b[12000]={};WideCharToMultiByte(CP_UTF8,0,w,-1,b,sizeof b,nullptr,nullptr);for(char*c=b;*c;c++)if(*c=='\\')*c='/';return b;
#else
  Dl_info di;return dladdr((void*)&drbHere,&di)&&di.dli_fname?di.dli_fname:"";
#endif
}
static void load(){
  if(loaded)return; loaded=true; BASE=std::make_shared<Instrument>(); auto&I=*BASE;
  std::string here=drbHere();
  auto up=[](std::string p){auto i=p.find_last_of('/');return i==std::string::npos?std::string("."):p.substr(0,i);};
  std::string a=up(here); // .../Contents/MacOS
  std::vector<std::string> tryit={up(a)+"/Resources/Instrument",a+"/Instrument"};
  if(const char*e=getenv("DRB_INSTRUMENT"))tryit.insert(tryit.begin(),e);
  for(auto&d:tryit)if(exists(d+"/instrument.txt")){I.dir=d;break;}
  parse(I,slurp(I.dir+"/instrument.txt"));
  if(I.name.empty()){I.name="Empty shell";I.id="com.richardboulanger.library.empty";}
  if(I.vendor.empty())I.vendor="Dr.B's Csound Instrument Library";
  if(I.version.empty())I.version="1.0.0";
  D={CLAP_VERSION_INIT,I.id.c_str(),I.name.c_str(),I.vendor.c_str(),I.url.c_str(),I.url.c_str(),"",I.version.c_str(),I.about.c_str(),I.fx?FEATFX:FEAT};
}

// ---------------------------------------------------------------- the Library plugin keeps every instrument that it has loaded
static const char*keepSub(){return BASE&&BASE->fx?"/Effects":"/Instruments";}
static std::string keepDir(){static std::string d;if(!d.empty())return d;std::vector<std::string> t;if(const char*e=getenv("DRB_KEEP"))t.push_back(e);
#ifdef _WIN32
  if(const wchar_t*h=_wgetenv(L"APPDATA"))t.push_back(fs::path(h).generic_u8string()+"/DrB Csound");
#else
  if(const char*h=getenv("HOME"))t.push_back(std::string(h)+"/.drb-csound");
#endif
  std::error_code e;t.push_back((fs::temp_directory_path(e)/"DrB Csound").generic_u8string());
  for(auto&x:t){fs::create_directories(U(x+keepSub()),e);std::string p=x+keepSub()+"/.try";{std::ofstream f(U(p));f<<"1";if(!f.flush())continue;}fs::remove(U(p),e);return d=x;}return d=t.back();}
static bool goodName(const std::string&n){if(n.empty()||n.size()>200||n[0]=='.')return false;for(unsigned char c:n)if(c<32||strchr("/\\:\"<>|*?",c))return false;auto i=n.find_last_of('.');if(i==std::string::npos)return false;std::string x=n.substr(i+1);for(auto&c:x)c=(char)tolower(c);for(auto g:{"csd","txt","html","wav","aif","aiff"})if(x==g)return true;return false;}
// writes the files into their own folder, named after the instrument and its contents, and reads the instrument
static std::string make(Files&F,std::shared_ptr<Instrument>&out){auto I=std::make_shared<Instrument>();uint64_t h=1469598103934665603ull,all=0;int have=0;
  for(auto&f:F){if(!goodName(f.first))return "A file of this instrument has a name that is not allowed: "+f.first;all+=f.second.size();if(f.first=="instrument.txt"){parse(*I,f.second);have|=1;}if(f.first=="instrument.csd")have|=2;if(f.first=="panel.html")have|=4;for(auto*s:{&f.first,&f.second})for(unsigned char c:*s)h=(h^c)*1099511628211ull;}
  if(have!=7||I->lib||I->name.empty())return "This is not a complete instrument.";if(I->fx!=BASE->fx)return I->fx?"This is an effect. It goes into the plugin for effects.":"This is an instrument. It goes into the plugin for instruments.";if(all>300u<<20)return "This instrument is too big.";
  std::string n;for(char c:I->id.substr(I->id.find_last_of('.')+1))n+=isalnum((unsigned char)c)||c=='-'||c=='_'?c:'-';char x[24];snprintf(x,sizeof x,"~%08x",(unsigned)(h^(h>>32)));
  I->dir=keepDir()+keepSub()+"/"+n+x;std::error_code e;fs::create_directories(U(I->dir),e);
  for(auto&f:F){std::string p=I->dir+"/"+f.first;if(fs::file_size(U(p),e)==f.second.size()&&!e)continue;std::ofstream o(U(p),std::ios::binary);o.write(f.second.data(),(std::streamsize)f.second.size());if(!o.flush())return "The instrument could not be written to the disk.";}
  fs::last_write_time(I->dir,fs::file_time_type::clock::now(),e);I->files=std::move(F);out=I;return "";}
static Files readDir(const std::string&d){Files F;std::error_code e;for(auto&x:fs::directory_iterator(U(d),e)){std::string n=x.path().filename().generic_u8string();if(x.is_regular_file(e)&&goodName(n))F.push_back({n,slurp(x.path().generic_u8string())});}std::sort(F.begin(),F.end());return F;}
static std::vector<std::array<std::string,3>> keptList(){std::vector<std::pair<fs::file_time_type,std::string>> L;std::error_code e;for(auto&x:fs::directory_iterator(U(keepDir()+keepSub()),e))if(x.is_directory(e)&&exists(x.path().generic_u8string()+"/panel.html"))L.push_back({fs::last_write_time(x.path(),e),x.path().filename().generic_u8string()});
  std::sort(L.rbegin(),L.rend());std::vector<std::array<std::string,3>> r;std::vector<std::string> seen;for(auto&l:L){auto id=l.second.substr(0,l.second.find('~'));if(std::find(seen.begin(),seen.end(),id)!=seen.end())continue;seen.push_back(id);std::ifstream f(U(keepDir()+keepSub()+"/"+l.second+"/instrument.txt"));std::string s,n,a;for(int i=0;i<8&&std::getline(f,s);i++){if(!s.compare(0,5,"name\t"))n=s.substr(5);if(!s.compare(0,6,"about\t"))a=s.substr(6);}r.push_back({l.second,n,a});}return r;}

// ---------------------------------------------------------------- the player's own sounds and drawings
// "drbS1", how many tables and channels, then each table (number, length, 16 bits for each value) and each channel (name, value)
std::string Shared::ownText(){std::lock_guard<std::mutex> l(om);if(own.empty()&&chan.empty())return "";std::string t="drbS1\n"+std::to_string(own.size())+"\t"+std::to_string(chan.size())+"\n";
  for(auto&o:own){t+=std::to_string(o.first)+"\t"+std::to_string(o.second.size())+"\n";for(float x:o.second){int v=(int)std::lround(std::min(1.f,std::max(-1.f,x))*32767);t+=(char)(v&255);t+=(char)((v>>8)&255);}}
  char b[80];for(auto&c:chan){snprintf(b,sizeof b,"\t%.9g\n",c.second);t+=c.first+b;}return t;}
bool Shared::ownRead(const std::string&t,size_t&k){if(t.compare(k,6,"drbS1\n"))return true;size_t p=k+6;auto line=[&]{auto e=t.find('\n',p);if(e==std::string::npos)e=t.size();auto s=t.substr(p,e-p);p=std::min(t.size(),e+1);return split(s,'\t');};auto h=line();if(h.size()<2)return false;int n=atoi(h[0].c_str()),m=atoi(h[1].c_str());if(n<0||n>16||m<0||m>32)return false;
  for(int i=0;i<n;i++){auto q=line();if(q.size()<2)return false;size_t z=(size_t)strtoull(q[1].c_str(),nullptr,10);if(z>2000000||z*2>t.size()-p)return false;std::vector<float> d(z);for(size_t j=0;j<z;j++)d[j]=(float)(int16_t)((unsigned char)t[p+2*j]|(unsigned char)t[p+2*j+1]<<8)/32767.f;p+=2*z;table(atoi(q[0].c_str()),std::move(d));}
  for(int i=0;i<m;i++){auto q=line();if(q.size()<2)return false;double v=atof(q[1].c_str());if(std::isfinite(v))channel(q[0],v);}
  {std::lock_guard<std::mutex> l(om);ownOut=true;}k=p;return true;}

// ---------------------------------------------------------------- Csound
struct Engine{
  std::shared_ptr<Instrument> I;explicit Engine(std::shared_ptr<Instrument> i):I(std::move(i)){}
  CSOUND*cs=nullptr;int ks=32,pos=0,nout=2,nin=2,wr=0,pad=0;float dl[LAT][2]={};double sr=44100;bool dead=false;std::vector<unsigned char> midi;size_t mp=0;std::string log;
  static int mopen(CSOUND*c,void**u,const char*){*u=csoundGetHostData(c);return 0;}
  static int mclose(CSOUND*,void*){return 0;}
  static int mread(CSOUND*c,void*,unsigned char*b,int n){auto e=(Engine*)csoundGetHostData(c);int i=0;while(i<n&&e->mp<e->midi.size())b[i++]=e->midi[e->mp++];if(e->mp>=e->midi.size()){e->midi.clear();e->mp=0;}return i;}
  static void msg(CSOUND*c,int,const char*f,va_list a){auto e=(Engine*)csoundGetHostData(c);char b[1024];vsnprintf(b,sizeof b,f,a);if(e&&e->log.size()<60000)e->log+=b;}
  bool start(double rate,const double*v){
    stop();sr=rate;dead=true;std::string t=slurp(I->dir+"/instrument.csd");if(t.empty())return false;
    ks=32;{auto k=t.find("ksmps");if(k!=std::string::npos){auto e=t.find('=',k);if(e!=std::string::npos&&e-k<20)ks=std::max(1,atoi(t.c_str()+e+1));}}
    if(I->files.empty())for(auto e:{"SSDIR","SADIR","SFDIR","INCDIR"})csoundSetGlobalEnv(e,I->dir.c_str());
    else for(auto&f:I->files){auto&n=f.first;if(n=="instrument.csd"||n=="instrument.txt"||n=="panel.html")continue;std::string a='"'+n+'"',b='"'+I->dir+"/"+n+'"';for(size_t k=0;(k=t.find(a,k))!=std::string::npos;k+=b.size())t.replace(k,a.size(),b);} // two instances can hold two instruments: each has its own paths
#ifdef CS7
    cs=csoundCreate(this,nullptr);
#else
    cs=csoundCreate(this);
#endif
    if(!cs)return false;
    csoundSetMessageCallback(cs,msg);
    auto opt=[&](const std::string&s){csoundSetOption(cs,s.c_str());};
    opt("-n");opt("-d");opt("-m0");
    char b[80];snprintf(b,sizeof b,"-r%g",rate);opt(b);snprintf(b,sizeof b,"-k%.10g",rate/ks);opt(b);
#ifdef CS7
    csoundSetHostAudioIO(cs);csoundSetHostMIDIIO(cs);
#else
    csoundSetHostImplementedAudioIO(cs,1,0);csoundSetHostImplementedMIDIIO(cs,1);
#endif
    csoundSetExternalMidiInOpenCallback(cs,mopen);csoundSetExternalMidiReadCallback(cs,mread);csoundSetExternalMidiInCloseCallback(cs,mclose);
#ifdef CS7
    int r=csoundCompileCSD(cs,t.c_str(),1,0);
#else
    int r=csoundCompileCsdText(cs,t.c_str());
#endif
    if(r)return false;
    for(size_t i=0;i<I->p.size();i++)csoundSetControlChannel(cs,I->p[i].ch.c_str(),v[i]);
    if(csoundStart(cs))return false;
    for(size_t i=0;i<I->p.size();i++)csoundSetControlChannel(cs,I->p[i].ch.c_str(),v[i]); // the orchestra may have put its own first values there
    ks=csoundGetKsmps(cs);
#ifdef CS7
    nout=csoundGetChannels(cs,0);
#else
    nout=csoundGetNchnls(cs);
#endif
#ifdef CS7
    nin=csoundGetChannels(cs,1);
#else
    nin=csoundGetNchnlsInput(cs);
#endif
    if(I->fx){auto in=(double*)csoundGetSpin(cs);if(in)std::fill(in,in+(size_t)ks*nin,0.);if(csoundPerformKsmps(cs))return false;pos=0;pad=std::max(0,(int)LAT-ks);wr=0;memset(dl,0,sizeof dl);}else pos=ks;
    dead=false;return true;}
  // an effect: one sample in, one sample out
  void through(float a,float b,float&l,float&r){if(dead||!cs){l=a;r=b;return;} // no effect: the sound goes on as it is
    if(pos>=ks){if(csoundPerformKsmps(cs)){dead=true;l=r=0;return;}pos=0;}
    int p=pos;next(l,r);if(auto in=(double*)csoundGetSpin(cs)){in[p*nin]=std::isfinite(a)?a:0;if(nin>1)in[p*nin+1]=std::isfinite(b)?b:0;}
    if(pad){std::swap(l,dl[wr][0]);std::swap(r,dl[wr][1]);if(++wr>=pad)wr=0;}}
  void setcc(size_t i,int c){if(cs&&i<I->p.size())csoundSetControlChannel(cs,("cc_"+I->p[i].ch).c_str(),c);}
  // a table or a channel of the player's own. The audio thread calls this between two blocks of Csound
  std::string seen[WATCH];int nseen=0,tick=0;
  void own(Job&j,std::atomic<double>*){if(dead||!cs)return;if(j.kind==0){double*p=nullptr;int n=csoundGetTable(cs,&p,j.table);if(n>0&&p){size_t m=std::min((size_t)n,j.d.size());memcpy(p,j.d.data(),m*sizeof(double));if((size_t)n>m)memset(p+m,0,((size_t)n-m)*sizeof(double));}}else if(j.kind==1)csoundSetControlChannel(cs,j.name.c_str(),j.v);else{nseen=(int)j.names.size();for(int i=0;i<nseen;i++)seen[i].swap(j.names[i]);}}
  void look(std::atomic<double>*o){if(!nseen||dead||!cs||++tick<24)return;tick=0;for(int i=0;i<nseen;i++){int e=0;double v=csoundGetControlChannel(cs,seen[i].c_str(),&e);if(!e&&std::isfinite(v))o[i]=v;}}
  void set(size_t i,double v){if(cs&&i<I->p.size())csoundSetControlChannel(cs,I->p[i].ch.c_str(),v);}
  void send(int a,int b,int c){if(midi.size()>4096)return;midi.push_back(a);midi.push_back(b);if((a&0xf0)!=0xd0&&(a&0xf0)!=0xc0)midi.push_back(c);}
  void next(float&l,float&r){if(dead||!cs){l=r=0;return;}if(pos>=ks){if(csoundPerformKsmps(cs)){dead=true;l=r=0;return;}pos=0;}
#ifdef CS7
    const double*o=(const double*)csoundGetSpout(cs)+pos*nout;
#else
    const double*o=(const double*)csoundGetSpout(cs)+pos*nout;
#endif
    double x=o[0],y=o[nout>1?1:0],m=I->fx?8:1;l=std::isfinite(x)?(float)std::min(m,std::max(-m,x)):0;r=std::isfinite(y)?(float)std::min(m,std::max(-m,y)):0;pos++;}
  void stop(){if(cs){csoundDestroy(cs);cs=nullptr;}midi.clear();mp=0;dead=true;}
  ~Engine(){stop();}
};

// ---------------------------------------------------------------- the plugin
struct P{clap_plugin pl;const clap_host*h;Shared S;Engine*E=nullptr;std::atomic<Engine*> next{nullptr},old{nullptr};std::atomic<bool> hold{false};std::atomic<uint32_t> later{0};double sr=44100;bool act=false;std::vector<double> sent;std::vector<int> moved;float vu[2]={0,0};
  void*gui=nullptr;uint32_t gw=1180,gh=820;std::thread::id main=std::this_thread::get_id();
  ~P(){delete E;delete next.load();delete old.load();}
};
static P*self(const clap_plugin*p){return(P*)p->plugin_data;}
// the instrument that the calling thread may look at: the sounding one while the plugin is active
static const Instrument&now(P*s){return s->E?*s->E->I:*s->S.I;}
// Live lists the parameters by itself when there are 64 or fewer. An instrument leaves room for sustain, aftertouch and pitch bend, which are parameters in a VST3
static int slots(){return BASE->fx?(int)SLOTS:(int)SLOTS-3;}
static int count(P*s){return s->S.lib?slots():std::min(slots(),(int)s->S.I->p.size());}
static uint32_t idAt(P*s,const Instrument&I,size_t i){return s->S.lib?(uint32_t)i+1:I.p[i].id;}
static int find(P*s,const Instrument&I,uint32_t id){if(s->S.lib)return id>=1&&id<=(uint32_t)slots()?(int)id-1:-1;for(size_t i=0;i<I.p.size();i++)if(I.p[i].id==id)return(int)i;return-1;}
static double snap(const Param&p,double v){v=std::min(1.,std::max(0.,v));return p.steps>1?std::round(v*(p.steps-1))/(p.steps-1):v;}

static bool init(const clap_plugin*){return true;}
static void destroy(const clap_plugin*p){delete self(p);}
static Engine*engine(P*s,std::shared_ptr<Instrument> i,const double*v,const int*cc){auto e=new Engine(i);if(i->lib)return e;bool ok=e->start(s->sr,v);if(ok)for(size_t k=0;k<i->p.size();k++)e->setcc(k,cc[k]);if(ok){std::lock_guard<std::mutex> l(s->S.om);for(auto&o:s->S.own){Job j;j.table=o.first;j.d.assign(o.second.begin(),o.second.end());e->own(j,s->S.seen);}for(auto&c:s->S.chan){Job j;j.kind=1;j.name=c.first;j.v=c.second;e->own(j,s->S.seen);}Job j;j.kind=2;j.names=s->S.watch;e->own(j,s->S.seen);}s->S.setLog(e->log,ok);if(getenv("DRB_LOG"))fprintf(stderr,"%s\n",e->log.c_str());return e;}
static bool activate(const clap_plugin*p,double sr,uint32_t,uint32_t){auto s=self(p);s->sr=sr;std::vector<double> v;std::vector<int> c;for(auto&a:s->S.v)v.push_back(a.load());for(auto&a:s->S.ccof)c.push_back(a.load());delete s->next.exchange(nullptr);delete s->old.exchange(nullptr);auto e=engine(s,s->S.I,v.data(),c.data());delete s->E;s->E=e;s->sent=v;s->act=true;return true;}
// the host reads the names and values again. A host that loads the state on another thread hears it later, on the main one: in an Audio Unit the two threads could wait for each other
static void rescan(P*s,uint32_t f){if(f)if(auto x=(const clap_host_params*)s->h->get_extension(s->h,CLAP_EXT_PARAMS))if(x->rescan)x->rescan(s->h,f);}
static void tell(P*s,uint32_t f){
#ifndef _WIN32
  if(std::this_thread::get_id()!=s->main){s->later|=f;s->h->request_callback(s->h);return;}
#endif
  rescan(s,f);}
// main thread: another instrument takes the place of this one. Csound compiles here; the sound changes over at the end of a block
static void change(P*s,std::shared_ptr<Instrument> i){s->S.forget();{Job*j;while(s->S.jobs.pop(j))delete j;}Engine*e=nullptr;if(s->act){std::vector<double> v;std::vector<int> c;for(auto&p:i->p){v.push_back(p.def);c.push_back(p.cc);}e=engine(s,i,v.data(),c.data());}
  delete s->old.exchange(nullptr);s->hold=true;s->S.take(i);if(e){delete s->next.exchange(e);delete s->old.exchange(nullptr);}s->hold=false;s->S.gen++;
  tell(s,CLAP_PARAM_RESCAN_INFO|CLAP_PARAM_RESCAN_TEXT|CLAP_PARAM_RESCAN_VALUES);
  if(auto x=(const clap_host_state*)s->h->get_extension(s->h,CLAP_EXT_STATE))if(x->mark_dirty)x->mark_dirty(s->h);}
static void deactivate(const clap_plugin*p){auto s=self(p);s->act=false;delete s->next.exchange(nullptr);delete s->old.exchange(nullptr);delete s->E;s->E=nullptr;}
static bool startp(const clap_plugin*){return true;}
static void stopp(const clap_plugin*){}
static void send(P*s,int a,int b,int c);
static void reset(const clap_plugin*p){auto s=self(p);if(!s->E)return;for(int c=0;c<16;c++){send(s,0xb0|c,64,0);send(s,0xb0|c,123,0);}}
static void send(P*s,int a,int b,int c){if(s->E)s->E->send(a,b,c);}
static void event(P*s,const clap_event_header*e){if(e->space_id!=CLAP_CORE_EVENT_SPACE_ID)return;const Instrument&I=now(s);
  switch(e->type){
   case CLAP_EVENT_NOTE_ON:case CLAP_EVENT_NOTE_OFF:case CLAP_EVENT_NOTE_CHOKE:{auto n=(const clap_event_note*)e;int c=n->channel<0?0:n->channel&15;if(n->key<0){send(s,0xb0|c,123,0);return;}bool on=e->type==CLAP_EVENT_NOTE_ON;int v=on?std::max(1,(int)std::lround(n->velocity*127)):0;send(s,(on?0x90:0x80)|c,n->key&127,v);s->S.key(n->key&127,on);break;}
   case CLAP_EVENT_MIDI:{auto m=(const clap_event_midi*)e;int k=m->data[0]&0xf0;if(k==0xf0)return;send(s,m->data[0],m->data[1],m->data[2]);if(k==0x90)s->S.key(m->data[1],m->data[2]>0);else if(k==0x80)s->S.key(m->data[1],false);else if(k==0xb0){s->S.cc.push({m->data[1],m->data[2]});for(size_t i=0;i<I.p.size();i++)if(s->S.ccof[i]==m->data[1]){s->S.v[i]=m->data[2]/127.;if(s->moved.size()<s->moved.capacity())s->moved.push_back((int)i);}}break;}
   case CLAP_EVENT_PARAM_VALUE:{auto v=(const clap_event_param_value*)e;int i=find(s,I,v->param_id);if(i>=0)s->S.v[i]=(size_t)i<I.p.size()?snap(I.p[i],v->value):v->value;break;}
  }}
static void outgoing(P*s,const clap_output_events*o){const Instrument&I=now(s);Edit x;while(s->S.edits.pop(x)){if(x.i<0){send(s,x.a,x.b,x.c);continue;}if(x.kind==3){if(s->E)s->E->setcc(x.i,x.a);continue;}if(!o||x.i>=count(s)||(size_t)x.i>=I.p.size())continue;
   if(x.kind!=1){clap_event_param_gesture g{};g.header={sizeof g,0,CLAP_CORE_EVENT_SPACE_ID,(uint16_t)(x.kind==0?CLAP_EVENT_PARAM_GESTURE_BEGIN:CLAP_EVENT_PARAM_GESTURE_END),0};g.param_id=idAt(s,I,x.i);o->try_push(o,&g.header);}
   else{clap_event_param_value v{};v.header={sizeof v,0,CLAP_CORE_EVENT_SPACE_ID,CLAP_EVENT_PARAM_VALUE,0};v.param_id=idAt(s,I,x.i);v.note_id=-1;v.port_index=-1;v.channel=-1;v.key=-1;v.value=x.v;o->try_push(o,&v.header);}}}
static clap_process_status process(const clap_plugin*p,const clap_process*q){auto s=self(p);outgoing(s,q->out_events);uint32_t n=q->in_events?q->in_events->size(q->in_events):0,k=0;
  if(!q->audio_outputs_count||!q->audio_outputs[0].data32)return CLAP_PROCESS_CONTINUE;float*L=q->audio_outputs[0].data32[0],*R=q->audio_outputs[0].channel_count>1?q->audio_outputs[0].data32[1]:L;const float*IL=nullptr,*IR=nullptr;if(BASE->fx&&q->audio_inputs_count&&q->audio_inputs[0].data32&&q->audio_inputs[0].channel_count){IL=q->audio_inputs[0].data32[0];IR=q->audio_inputs[0].channel_count>1?q->audio_inputs[0].data32[1]:IL;}double a=0,b=0;Engine*nx=s->next.load();float fade=nx?1.f/q->frames_count:0;if(!s->E)return CLAP_PROCESS_CONTINUE;
  for(uint32_t i=0;i<q->frames_count;i++){while(k<n){auto e=q->in_events->get(q->in_events,k);if(e->time>i)break;event(s,e);k++;}
    if(s->E->pos>=s->E->ks&&!s->hold&&!nx){Job*j;while(s->S.jobs.pop(j)){s->E->own(*j,s->S.seen);if(!s->S.done.push(j))break;}s->E->look(s->S.seen);}
    if(s->E->pos>=s->E->ks&&!s->hold&&!nx)for(size_t j=0;j<s->sent.size();j++){double v=s->S.v[j].load(std::memory_order_relaxed);if(v!=s->sent[j]){s->sent[j]=v;s->E->set(j,v);}}
    float l,r;if(IL)s->E->through(IL[i],IR[i],l,r);else s->E->next(l,r);if(nx){float g=1-fade*(i+1);l*=g;r*=g;}L[i]=l;R[i]=r;a+=l*l;b+=r*r;}
  while(k<n)event(s,q->in_events->get(q->in_events,k++));
  for(int i:s->moved){clap_event_param_value v{};v.header={sizeof v,0,CLAP_CORE_EVENT_SPACE_ID,CLAP_EVENT_PARAM_VALUE,0};v.param_id=idAt(s,now(s),i);v.note_id=-1;v.port_index=-1;v.channel=-1;v.key=-1;v.value=s->S.v[i];if(q->out_events)q->out_events->try_push(q->out_events,&v.header);}s->moved.clear();
  if(nx&&!s->hold&&!s->old.load()&&(nx=s->next.exchange(nullptr))){s->old=s->E;s->E=nx;for(auto&x:s->sent)x=-1;}
  if(q->frames_count){float c=std::exp(-(float)q->frames_count/(float)(s->sr*.12));s->vu[0]=s->vu[0]*c+(1-c)*(float)(a/q->frames_count);s->vu[1]=s->vu[1]*c+(1-c)*(float)(b/q->frames_count);s->S.vu[0]=std::sqrt(s->vu[0]);s->S.vu[1]=std::sqrt(s->vu[1]);}
  return CLAP_PROCESS_CONTINUE;}

static uint32_t apc(const clap_plugin*,bool in){return in?(BASE->fx?1:0):1;}
static bool apg(const clap_plugin*,uint32_t i,bool in,clap_audio_port_info*o){if((in&&!BASE->fx)||i)return false;memset(o,0,sizeof*o);o->id=in?1:0;snprintf(o->name,sizeof o->name,"Main");o->flags=CLAP_AUDIO_PORT_IS_MAIN;o->channel_count=2;o->port_type=CLAP_PORT_STEREO;o->in_place_pair=CLAP_INVALID_ID;return true;}
static const clap_plugin_audio_ports AP={apc,apg};
static uint32_t lat(const clap_plugin*){return LAT;}
static const clap_plugin_latency LA={lat};
static uint32_t tail(const clap_plugin*){return INT32_MAX;} // a feedback delay can sound for as long as it likes
static const clap_plugin_tail TA={tail};
static uint32_t npc(const clap_plugin*,bool in){return in&&!BASE->fx?1:0;} // an effect needs no notes
static bool npg(const clap_plugin*,uint32_t i,bool in,clap_note_port_info*o){if(!in||i||BASE->fx)return false;memset(o,0,sizeof*o);o->supported_dialects=CLAP_NOTE_DIALECT_CLAP|CLAP_NOTE_DIALECT_MIDI;o->preferred_dialect=CLAP_NOTE_DIALECT_MIDI;snprintf(o->name,sizeof o->name,"MIDI in");return true;}
static const clap_plugin_note_ports NP={npc,npg};
static uint32_t pc(const clap_plugin*p){return(uint32_t)count(self(p));}
static bool pi(const clap_plugin*q,uint32_t i,clap_param_info*o){auto s=self(q);const Instrument&I=*s->S.I;if((int)i>=count(s))return false;memset(o,0,sizeof*o);o->id=idAt(s,I,i);o->flags=CLAP_PARAM_IS_AUTOMATABLE;o->min_value=0;o->max_value=1;if(i<I.p.size()){auto&p=I.p[i];o->default_value=snap(p,p.def);snprintf(o->name,sizeof o->name,"%s",p.name.c_str());if(!s->S.lib)snprintf(o->module,sizeof o->module,"%s",p.module.c_str());}else snprintf(o->name,sizeof o->name,"Free %u",i+1);return true;}
static bool pv(const clap_plugin*p,clap_id id,double*v){int i=find(self(p),*self(p)->S.I,id);if(i<0)return false;*v=self(p)->S.v[i];return true;}
static bool vt(const clap_plugin*q,clap_id id,double v,char*o,uint32_t n){const Instrument&I=*self(q)->S.I;int i=find(self(q),I,id);if(i<0)return false;if((size_t)i>=I.p.size()){snprintf(o,n,"%.3f",v);return true;}auto&p=I.p[i];if(p.text.size()>1){size_t k=(size_t)std::lround(std::min(1.,std::max(0.,v))*(p.text.size()-1));snprintf(o,n,"%s",p.text[k].c_str());}else snprintf(o,n,"%.3f",v);return true;}
static bool tv(const clap_plugin*q,clap_id id,const char*t,double*v){const Instrument&I=*self(q)->S.I;int i=find(self(q),I,id);if(i<0)return false;if((size_t)i>=I.p.size()){char*e;*v=strtod(t,&e);return e!=t;}auto&p=I.p[i];size_t m=p.text.size();for(size_t k=0;k<m;k++)if(p.text[k]==t){size_t e=k;while(e+1<m&&p.text[e+1]==t)e++;*v=m>1?.5*(k+e)/(m-1):0;*v=snap(p,*v);return true;}
  char*e;double x=strtod(t,&e);if(e==t)return false;double best=1e300;for(size_t k=0;k<m;k++){double d=std::fabs(atof(p.text[k].c_str())-x);if(d<best){best=d;*v=m>1?(double)k/(m-1):0;}}return m>0;}
static void pf(const clap_plugin*p,const clap_input_events*in,const clap_output_events*o){auto s=self(p);if(in)for(uint32_t i=0,n=in->size(in);i<n;i++)event(s,in->get(in,i));outgoing(s,o);}
// the parameter of the fader that listens to a MIDI controller, for a VST3
extern "C" uint32_t drb_cc(const void*q,int cc){auto s=self((const clap_plugin*)q);const Instrument&I=*s->S.I;for(int i=0,n=std::min(count(s),(int)I.p.size());i<n;i++)if(s->S.ccof[i]==cc)return idAt(s,I,i);return 0xffffffffu;}
static const clap_plugin_params PA={pc,pi,pv,vt,tv,pf};
static bool sv(const clap_plugin*p,const clap_ostream*o){const Instrument&I=*self(p)->S.I;std::string t;if(self(p)->S.lib&&!I.lib){t="drbL1\n"+std::to_string(I.files.size())+"\n";for(auto&f:I.files)t+=f.first+"\t"+std::to_string(f.second.size())+"\n";for(auto&f:I.files)t+=f.second;}t+=self(p)->S.ownText();t+="drb1\n";char b[64];for(size_t i=0;i<I.p.size();i++){snprintf(b,sizeof b,"\t%.9g\t%d\n",self(p)->S.v[i].load(),self(p)->S.ccof[i].load());t+=I.p[i].ch+b;}size_t k=0;while(k<t.size()){auto n=o->write(o,t.data()+k,t.size()-k);if(n<=0)return false;k+=(size_t)n;}return true;}
static bool ld(const clap_plugin*p,const clap_istream*in){std::string t;char b[4096];int64_t n;while((n=in->read(in,b,sizeof b))>0)t.append(b,(size_t)n);if(n<0)return false;
  if(self(p)->S.lib&&!t.compare(0,6,"drbL1\n")){size_t k=6;auto line=[&]{auto e=t.find('\n',k);if(e==std::string::npos)e=t.size();auto s=t.substr(k,e-k);k=std::min(t.size(),e+1);return s;};int m=atoi(line().c_str());if(m<1||m>500)return false;Files F;std::vector<size_t> z;for(int i=0;i<m;i++){auto q=split(line(),'\t');if(q.size()<2)return false;F.push_back({q[0],""});z.push_back((size_t)strtoull(q[1].c_str(),nullptr,10));}
    for(int i=0;i<m;i++){if(z[i]>t.size()-k)return false;F[i].second=t.substr(k,z[i]);k+=z[i];}t=t.substr(k);if(F!=self(p)->S.I->files){std::shared_ptr<Instrument> i;if(!make(F,i).empty())return false;change(self(p),i);}}
  {size_t k=0;if(!self(p)->S.ownRead(t,k))return false;t=t.substr(k);}
  if(t.compare(0,5,"drb1\n"))return false;const Instrument&I=*self(p)->S.I;
  for(auto&l:split(t,'\n')){auto q=split(l,'\t');if(q.size()<2)continue;for(size_t i=0;i<I.p.size();i++)if(I.p[i].ch==q[0]){double v=atof(q[1].c_str());self(p)->S.v[i]=std::isfinite(v)?snap(I.p[i],v):I.p[i].def;if(q.size()>2){int c=atoi(q[2].c_str());self(p)->S.ccof[i]=c<0||c>127?-1:c;Edit x;x.i=(int)i;x.kind=3;x.a=self(p)->S.ccof[i];self(p)->S.edits.push(x);}}}
  tell(self(p),CLAP_PARAM_RESCAN_VALUES);return true;}
static const clap_plugin_state ST={sv,ld};

#ifdef _WIN32
#define DRB_API CLAP_WINDOW_API_WIN32
#else
#define DRB_API CLAP_WINDOW_API_X11
#endif
static bool ga(const clap_plugin*,const char*a,bool f){return!f&&!strcmp(a,DRB_API);}
static bool gp(const clap_plugin*,const char**a,bool*f){*a=DRB_API;*f=false;return true;}
static bool gc(const clap_plugin*p,const char*a,bool f){if(!ga(p,a,f))return false;auto s=self(p);if(!s->gui)s->gui=guiCreate(&s->S,s->gw,s->gh);return s->gui;}
static void gd(const clap_plugin*p){auto s=self(p);if(s->gui)guiDestroy(s->gui);s->gui=nullptr;}
static bool gs(const clap_plugin*,double){return false;}
static bool gz(const clap_plugin*p,uint32_t*w,uint32_t*h){*w=self(p)->gw;*h=self(p)->gh;return true;}
static bool gr(const clap_plugin*){return true;}
static bool gh(const clap_plugin*,clap_gui_resize_hints*h){*h={true,true,false,0,0};return true;}
static bool gj(const clap_plugin*,uint32_t*w,uint32_t*h){*w=std::min(2400u,std::max(700u,*w));*h=std::min(1800u,std::max(480u,*h));return true;}
static bool gt(const clap_plugin*p,uint32_t w,uint32_t h){auto s=self(p);s->gw=w;s->gh=h;if(s->gui)guiSize(s->gui,w,h);return true;}
static bool gpa(const clap_plugin*p,const clap_window*w){auto s=self(p);if(!s->gui)return false;
#ifdef _WIN32
  guiParent(s->gui,w->win32);
#else
  guiParent(s->gui,(void*)(uintptr_t)w->x11);
#endif
  return true;}
static bool gtr(const clap_plugin*,const clap_window*){return false;}
static void gti(const clap_plugin*,const char*){}
static bool gsh(const clap_plugin*p){if(self(p)->gui)guiShow(self(p)->gui,true);return true;}
static bool ghi(const clap_plugin*p){if(self(p)->gui)guiShow(self(p)->gui,false);return true;}
static const clap_plugin_gui GU={ga,gp,gc,gd,gs,gz,gr,gh,gj,gt,gpa,gtr,gti,gsh,ghi};
static const void*ext(const clap_plugin*,const char*i){if(!strcmp(i,CLAP_EXT_AUDIO_PORTS))return&AP;if(!strcmp(i,CLAP_EXT_NOTE_PORTS))return&NP;if(!strcmp(i,CLAP_EXT_PARAMS))return&PA;if(!strcmp(i,CLAP_EXT_STATE))return&ST;if(BASE->fx&&!strcmp(i,CLAP_EXT_LATENCY))return&LA;if(BASE->fx&&!strcmp(i,CLAP_EXT_TAIL))return&TA;
  if(!strcmp(i,CLAP_EXT_GUI))return&GU;
  return nullptr;}
static void omt(const clap_plugin*p){if(self(p)->gui)guiMain(self(p)->gui);rescan(self(p),self(p)->later.exchange(0));}

static uint32_t fc(const clap_plugin_factory*){load();return 1;}
static const clap_plugin_descriptor*fd(const clap_plugin_factory*,uint32_t i){load();return i?nullptr:&D;}
static const clap_plugin*fm(const clap_plugin_factory*,const clap_host*h,const char*id){load();if(strcmp(id,D.id))return nullptr;auto s=new P;s->h=h;s->moved.reserve(256);s->S.onMain=[h]{h->request_callback(h);};s->S.init(BASE,[h]{if(auto e=(const clap_host_params*)h->get_extension(h,CLAP_EXT_PARAMS))if(e->request_flush)e->request_flush(h);});
  if(s->S.lib){s->S.keep=keepDir();s->S.put=[s](Files&F){std::shared_ptr<Instrument> i;auto e=make(F,i);if(e.empty())change(s,i);return e;};s->S.again=[s](const std::string&d){if(d.empty()||d[0]=='.'||d.find('/')!=std::string::npos)return std::string("This instrument is not on this computer.");auto F=readDir(keepDir()+keepSub()+"/"+d);return s->S.put(F);};s->S.kept=keptList;
    s->gw=1360;s->gh=860;
  }
  if(!s->S.lib){std::string n=BASE->id.substr(BASE->id.find_last_of('.')+1),q;if(!BASE->stamp.empty())n+="-"+BASE->stamp.substr(0,24);/* a new export brings its own sound and drawing */for(char c:n)q+=isalnum((unsigned char)c)||c=='-'||c=='_'?c:'-';std::error_code e;fs::create_directories(U(keepDir()+"/Own"),e);s->S.ownFile=keepDir()+"/Own/"+q+".drb";std::string t=slurp(s->S.ownFile);size_t k=0;if(!t.empty())s->S.ownRead(t,k);s->S.ownNew=false;}
  s->pl={&D,s,init,destroy,activate,deactivate,startp,stopp,reset,process,ext,omt};return&s->pl;}
static const clap_plugin_factory FA={fc,fd,fm};
bool drb_init(const char*){load();return true;}
void drb_deinit(){}
const void*drb_factory(const char*i){return strcmp(i,CLAP_PLUGIN_FACTORY_ID)?nullptr:&FA;}
