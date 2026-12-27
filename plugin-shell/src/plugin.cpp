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
#ifndef _WIN32
#include <dlfcn.h>
#endif

static Instrument I; static bool loaded=false;
static clap_plugin_descriptor D; static const char* FEAT[]={CLAP_PLUGIN_FEATURE_INSTRUMENT,CLAP_PLUGIN_FEATURE_SYNTHESIZER,CLAP_PLUGIN_FEATURE_STEREO,nullptr};

static std::string slurp(const std::string&p){std::ifstream f(p,std::ios::binary);std::stringstream s;s<<f.rdbuf();return s.str();}
static std::vector<std::string> split(const std::string&s,char c){std::vector<std::string> r;std::string x;for(char q:s){if(q==c){r.push_back(x);x.clear();}else x+=q;}r.push_back(x);return r;}
static uint32_t idOf(const std::string&s){uint32_t h=2166136261u;for(unsigned char c:s)h=(h^c)*16777619u;return h&0x3fffffff;}
static bool exists(const std::string&p){std::ifstream f(p);return f.good();}

static void load(){
  if(loaded)return; loaded=true;
  std::string here;
#ifndef _WIN32
  Dl_info di; if(dladdr((void*)&load,&di)&&di.dli_fname)here=di.dli_fname;
#endif
  auto up=[](std::string p){auto i=p.find_last_of('/');return i==std::string::npos?std::string("."):p.substr(0,i);};
  std::string a=up(here); // .../Contents/MacOS
  std::vector<std::string> tryit={up(a)+"/Resources/Instrument",a+"/Instrument"};
  if(const char*e=getenv("DRB_INSTRUMENT"))tryit.insert(tryit.begin(),e);
  for(auto&d:tryit)if(exists(d+"/instrument.txt")){I.dir=d;break;}
  std::istringstream f(slurp(I.dir+"/instrument.txt"));std::string l;
  while(std::getline(f,l)){if(!l.empty()&&l.back()=='\r')l.pop_back();auto q=split(l,'\t');if(q.size()<2)continue;
    if(q[0]=="id")I.id=q[1];else if(q[0]=="name")I.name=q[1];else if(q[0]=="vendor")I.vendor=q[1];else if(q[0]=="version")I.version=q[1];else if(q[0]=="about")I.about=q[1];else if(q[0]=="url")I.url=q[1];
    else if(q[0]=="p"&&q.size()>=7){Param p;p.ch=q[1];p.module=q[2];p.name=q[3];p.def=std::min(1.,std::max(0.,atof(q[4].c_str())));p.steps=atoi(q[5].c_str());p.text=split(q[6],'|');if(q.size()>7)p.cc=atoi(q[7].c_str());p.id=idOf(p.ch);I.p.push_back(p);}}
  if(I.name.empty()){I.name="Empty shell";I.id="com.richardboulanger.library.empty";}
  if(I.vendor.empty())I.vendor="Dr.B's Csound Instrument Library";
  if(I.version.empty())I.version="1.0.0";
  D={CLAP_VERSION_INIT,I.id.c_str(),I.name.c_str(),I.vendor.c_str(),I.url.c_str(),I.url.c_str(),"",I.version.c_str(),I.about.c_str(),FEAT};
}
const Instrument& instrument(){load();return I;}

// ---------------------------------------------------------------- Csound
struct Engine{
  CSOUND*cs=nullptr;int ks=32,pos=0,nout=2;double sr=44100;bool dead=false;std::vector<unsigned char> midi;size_t mp=0;std::string log;
  static int mopen(CSOUND*c,void**u,const char*){*u=csoundGetHostData(c);return 0;}
  static int mclose(CSOUND*,void*){return 0;}
  static int mread(CSOUND*c,void*,unsigned char*b,int n){auto e=(Engine*)csoundGetHostData(c);int i=0;while(i<n&&e->mp<e->midi.size())b[i++]=e->midi[e->mp++];if(e->mp>=e->midi.size()){e->midi.clear();e->mp=0;}return i;}
  static void msg(CSOUND*c,int,const char*f,va_list a){auto e=(Engine*)csoundGetHostData(c);char b[1024];vsnprintf(b,sizeof b,f,a);if(e&&e->log.size()<60000)e->log+=b;}
  bool start(double rate,const double*v){
    stop();sr=rate;dead=true;std::string t=slurp(I.dir+"/instrument.csd");if(t.empty())return false;
    ks=32;{auto k=t.find("ksmps");if(k!=std::string::npos){auto e=t.find('=',k);if(e!=std::string::npos&&e-k<20)ks=std::max(1,atoi(t.c_str()+e+1));}}
for(auto e:{"SSDIR","SADIR","SFDIR","INCDIR"})csoundSetGlobalEnv(e,I.dir.c_str());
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
    for(size_t i=0;i<I.p.size();i++)csoundSetControlChannel(cs,I.p[i].ch.c_str(),v[i]);
    if(csoundStart(cs))return false;
    ks=csoundGetKsmps(cs);
#ifdef CS7
    nout=csoundGetChannels(cs,0);
#else
    nout=csoundGetNchnls(cs);
#endif
    pos=ks;dead=false;return true;}
  void setcc(size_t i,int c){if(cs)csoundSetControlChannel(cs,("cc_"+I.p[i].ch).c_str(),c);}
  void set(size_t i,double v){if(cs)csoundSetControlChannel(cs,I.p[i].ch.c_str(),v);}
  void send(int a,int b,int c){if(midi.size()>4096)return;midi.push_back(a);midi.push_back(b);if((a&0xf0)!=0xd0&&(a&0xf0)!=0xc0)midi.push_back(c);}
  void next(float&l,float&r){if(dead||!cs){l=r=0;return;}if(pos>=ks){if(csoundPerformKsmps(cs)){dead=true;l=r=0;return;}pos=0;}
#ifdef CS7
    const double*o=(const double*)csoundGetSpout(cs)+pos*nout;
#else
    const double*o=(const double*)csoundGetSpout(cs)+pos*nout;
#endif
    double x=o[0],y=o[nout>1?1:0];l=std::isfinite(x)?(float)std::min(1.,std::max(-1.,x)):0;r=std::isfinite(y)?(float)std::min(1.,std::max(-1.,y)):0;pos++;}
  void stop(){if(cs){csoundDestroy(cs);cs=nullptr;}midi.clear();mp=0;dead=true;}
  ~Engine(){stop();}
};

// ---------------------------------------------------------------- the plugin
struct P{clap_plugin pl;const clap_host*h;Shared S;Engine E;double sr=44100;bool act=false;std::vector<double> sent;std::vector<int> moved;float vu[2]={0,0};
#ifdef __APPLE__
  void*gui=nullptr;uint32_t gw=1180,gh=820;
#endif
};
static P*self(const clap_plugin*p){return(P*)p->plugin_data;}
static int find(uint32_t id){for(size_t i=0;i<I.p.size();i++)if(I.p[i].id==id)return(int)i;return-1;}
static double snap(const Param&p,double v){v=std::min(1.,std::max(0.,v));return p.steps>1?std::round(v*(p.steps-1))/(p.steps-1):v;}

static bool init(const clap_plugin*){return true;}
static void destroy(const clap_plugin*p){delete self(p);}
static bool activate(const clap_plugin*p,double sr,uint32_t,uint32_t){auto s=self(p);s->sr=sr;std::vector<double> v;for(auto&a:s->S.v)v.push_back(a.load());bool ok=s->E.start(sr,v.data());if(ok)for(size_t i=0;i<I.p.size();i++)s->E.setcc(i,s->S.ccof[i]);s->sent=v;s->S.setLog(s->E.log,ok);if(getenv("DRB_LOG"))fprintf(stderr,"%s\n",s->E.log.c_str());s->act=true;return true;}
static void deactivate(const clap_plugin*p){auto s=self(p);s->act=false;s->E.stop();}
static bool startp(const clap_plugin*){return true;}
static void stopp(const clap_plugin*){}
static void reset(const clap_plugin*p){auto s=self(p);for(int c=0;c<16;c++){s->E.send(0xb0|c,64,0);s->E.send(0xb0|c,123,0);}}
static void event(P*s,const clap_event_header*e){if(e->space_id!=CLAP_CORE_EVENT_SPACE_ID)return;
  switch(e->type){
   case CLAP_EVENT_NOTE_ON:case CLAP_EVENT_NOTE_OFF:case CLAP_EVENT_NOTE_CHOKE:{auto n=(const clap_event_note*)e;int c=n->channel<0?0:n->channel&15;if(n->key<0){s->E.send(0xb0|c,123,0);return;}bool on=e->type==CLAP_EVENT_NOTE_ON;int v=on?std::max(1,(int)std::lround(n->velocity*127)):0;s->E.send((on?0x90:0x80)|c,n->key&127,v);s->S.key(n->key&127,on);break;}
   case CLAP_EVENT_MIDI:{auto m=(const clap_event_midi*)e;int k=m->data[0]&0xf0;if(k==0xf0)return;s->E.send(m->data[0],m->data[1],m->data[2]);if(k==0x90)s->S.key(m->data[1],m->data[2]>0);else if(k==0x80)s->S.key(m->data[1],false);else if(k==0xb0){s->S.cc.push({m->data[1],m->data[2]});for(size_t i=0;i<I.p.size();i++)if(s->S.ccof[i]==m->data[1]){s->S.v[i]=m->data[2]/127.;if(s->moved.size()<s->moved.capacity())s->moved.push_back((int)i);}}break;}
   case CLAP_EVENT_PARAM_VALUE:{auto v=(const clap_event_param_value*)e;int i=find(v->param_id);if(i>=0)s->S.v[i]=snap(I.p[i],v->value);break;}
  }}
static void outgoing(P*s,const clap_output_events*o){Edit x;while(s->S.edits.pop(x)){if(x.i<0){s->E.send(x.a,x.b,x.c);continue;}if(x.kind==3){s->E.setcc(x.i,x.a);continue;}if(!o)continue;
   if(x.kind!=1){clap_event_param_gesture g{};g.header={sizeof g,0,CLAP_CORE_EVENT_SPACE_ID,(uint16_t)(x.kind==0?CLAP_EVENT_PARAM_GESTURE_BEGIN:CLAP_EVENT_PARAM_GESTURE_END),0};g.param_id=I.p[x.i].id;o->try_push(o,&g.header);}
   else{clap_event_param_value v{};v.header={sizeof v,0,CLAP_CORE_EVENT_SPACE_ID,CLAP_EVENT_PARAM_VALUE,0};v.param_id=I.p[x.i].id;v.note_id=-1;v.port_index=-1;v.channel=-1;v.key=-1;v.value=x.v;o->try_push(o,&v.header);}}}
static clap_process_status process(const clap_plugin*p,const clap_process*q){auto s=self(p);outgoing(s,q->out_events);uint32_t n=q->in_events?q->in_events->size(q->in_events):0,k=0;
  if(!q->audio_outputs_count||!q->audio_outputs[0].data32)return CLAP_PROCESS_CONTINUE;float*L=q->audio_outputs[0].data32[0],*R=q->audio_outputs[0].channel_count>1?q->audio_outputs[0].data32[1]:L;double a=0,b=0;
  for(uint32_t i=0;i<q->frames_count;i++){while(k<n){auto e=q->in_events->get(q->in_events,k);if(e->time>i)break;event(s,e);k++;}
    if(s->E.pos>=s->E.ks)for(size_t j=0;j<s->sent.size();j++){double v=s->S.v[j].load(std::memory_order_relaxed);if(v!=s->sent[j]){s->sent[j]=v;s->E.set(j,v);}}
    float l,r;s->E.next(l,r);L[i]=l;R[i]=r;a+=l*l;b+=r*r;}
  while(k<n)event(s,q->in_events->get(q->in_events,k++));
  for(int i:s->moved){clap_event_param_value v{};v.header={sizeof v,0,CLAP_CORE_EVENT_SPACE_ID,CLAP_EVENT_PARAM_VALUE,0};v.param_id=I.p[i].id;v.note_id=-1;v.port_index=-1;v.channel=-1;v.key=-1;v.value=s->S.v[i];if(q->out_events)q->out_events->try_push(q->out_events,&v.header);}s->moved.clear();
  if(q->frames_count){float c=std::exp(-(float)q->frames_count/(float)(s->sr*.12));s->vu[0]=s->vu[0]*c+(1-c)*(float)(a/q->frames_count);s->vu[1]=s->vu[1]*c+(1-c)*(float)(b/q->frames_count);s->S.vu[0]=std::sqrt(s->vu[0]);s->S.vu[1]=std::sqrt(s->vu[1]);}
  return CLAP_PROCESS_CONTINUE;}

static uint32_t apc(const clap_plugin*,bool in){return in?0:1;}
static bool apg(const clap_plugin*,uint32_t i,bool in,clap_audio_port_info*o){if(in||i)return false;memset(o,0,sizeof*o);snprintf(o->name,sizeof o->name,"Main");o->flags=CLAP_AUDIO_PORT_IS_MAIN;o->channel_count=2;o->port_type=CLAP_PORT_STEREO;o->in_place_pair=CLAP_INVALID_ID;return true;}
static const clap_plugin_audio_ports AP={apc,apg};
static uint32_t npc(const clap_plugin*,bool in){return in?1:0;}
static bool npg(const clap_plugin*,uint32_t i,bool in,clap_note_port_info*o){if(!in||i)return false;memset(o,0,sizeof*o);o->supported_dialects=CLAP_NOTE_DIALECT_CLAP|CLAP_NOTE_DIALECT_MIDI;o->preferred_dialect=CLAP_NOTE_DIALECT_MIDI;snprintf(o->name,sizeof o->name,"MIDI in");return true;}
static const clap_plugin_note_ports NP={npc,npg};
static uint32_t pc(const clap_plugin*){return(uint32_t)I.p.size();}
static bool pi(const clap_plugin*,uint32_t i,clap_param_info*o){if(i>=I.p.size())return false;auto&p=I.p[i];memset(o,0,sizeof*o);o->id=p.id;o->flags=CLAP_PARAM_IS_AUTOMATABLE;o->min_value=0;o->max_value=1;o->default_value=snap(p,p.def);snprintf(o->name,sizeof o->name,"%s",p.name.c_str());snprintf(o->module,sizeof o->module,"%s",p.module.c_str());return true;}
static bool pv(const clap_plugin*p,clap_id id,double*v){int i=find(id);if(i<0)return false;*v=self(p)->S.v[i];return true;}
static bool vt(const clap_plugin*,clap_id id,double v,char*o,uint32_t n){int i=find(id);if(i<0)return false;auto&p=I.p[i];if(p.text.size()>1){size_t k=(size_t)std::lround(std::min(1.,std::max(0.,v))*(p.text.size()-1));snprintf(o,n,"%s",p.text[k].c_str());}else snprintf(o,n,"%.3f",v);return true;}
static bool tv(const clap_plugin*,clap_id id,const char*t,double*v){int i=find(id);if(i<0)return false;auto&p=I.p[i];size_t m=p.text.size();for(size_t k=0;k<m;k++)if(p.text[k]==t){size_t e=k;while(e+1<m&&p.text[e+1]==t)e++;*v=m>1?.5*(k+e)/(m-1):0;*v=snap(p,*v);return true;}
  char*e;double x=strtod(t,&e);if(e==t)return false;double best=1e300;for(size_t k=0;k<m;k++){double d=std::fabs(atof(p.text[k].c_str())-x);if(d<best){best=d;*v=m>1?(double)k/(m-1):0;}}return m>0;}
static void pf(const clap_plugin*p,const clap_input_events*in,const clap_output_events*o){auto s=self(p);if(in)for(uint32_t i=0,n=in->size(in);i<n;i++)event(s,in->get(in,i));outgoing(s,o);}
static const clap_plugin_params PA={pc,pi,pv,vt,tv,pf};
static bool sv(const clap_plugin*p,const clap_ostream*o){std::string t="drb1\n";char b[64];for(size_t i=0;i<I.p.size();i++){snprintf(b,sizeof b,"\t%.9g\t%d\n",self(p)->S.v[i].load(),self(p)->S.ccof[i].load());t+=I.p[i].ch+b;}size_t k=0;while(k<t.size()){auto n=o->write(o,t.data()+k,t.size()-k);if(n<=0)return false;k+=(size_t)n;}return true;}
static bool ld(const clap_plugin*p,const clap_istream*in){std::string t;char b[4096];int64_t n;while((n=in->read(in,b,sizeof b))>0)t.append(b,(size_t)n);if(n<0||t.compare(0,5,"drb1\n"))return false;
  for(auto&l:split(t,'\n')){auto q=split(l,'\t');if(q.size()<2)continue;for(size_t i=0;i<I.p.size();i++)if(I.p[i].ch==q[0]){double v=atof(q[1].c_str());self(p)->S.v[i]=std::isfinite(v)?snap(I.p[i],v):I.p[i].def;if(q.size()>2){int c=atoi(q[2].c_str());self(p)->S.ccof[i]=c<0||c>127?-1:c;Edit x;x.i=(int)i;x.kind=3;x.a=self(p)->S.ccof[i];self(p)->S.edits.push(x);}}}
  auto h=self(p)->h;if(auto e=(const clap_host_params*)h->get_extension(h,CLAP_EXT_PARAMS))if(e->rescan)e->rescan(h,CLAP_PARAM_RESCAN_VALUES);return true;}
static const clap_plugin_state ST={sv,ld};

#ifdef __APPLE__
static bool ga(const clap_plugin*,const char*a,bool f){return!f&&!strcmp(a,CLAP_WINDOW_API_COCOA);}
static bool gp(const clap_plugin*,const char**a,bool*f){*a=CLAP_WINDOW_API_COCOA;*f=false;return true;}
static bool gc(const clap_plugin*p,const char*a,bool f){if(!ga(p,a,f))return false;auto s=self(p);if(!s->gui)s->gui=guiCreate(&s->S,s->gw,s->gh);return s->gui;}
static void gd(const clap_plugin*p){auto s=self(p);if(s->gui)guiDestroy(s->gui);s->gui=nullptr;}
static bool gs(const clap_plugin*,double){return false;}
static bool gz(const clap_plugin*p,uint32_t*w,uint32_t*h){*w=self(p)->gw;*h=self(p)->gh;return true;}
static bool gr(const clap_plugin*){return true;}
static bool gh(const clap_plugin*,clap_gui_resize_hints*h){*h={true,true,false,0,0};return true;}
static bool gj(const clap_plugin*,uint32_t*w,uint32_t*h){*w=std::min(2400u,std::max(700u,*w));*h=std::min(1800u,std::max(480u,*h));return true;}
static bool gt(const clap_plugin*p,uint32_t w,uint32_t h){auto s=self(p);s->gw=w;s->gh=h;if(s->gui)guiSize(s->gui,w,h);return true;}
static bool gpa(const clap_plugin*p,const clap_window*w){auto s=self(p);if(!s->gui)return false;guiParent(s->gui,w->cocoa);return true;}
static bool gtr(const clap_plugin*,const clap_window*){return false;}
static void gti(const clap_plugin*,const char*){}
static bool gsh(const clap_plugin*p){if(self(p)->gui)guiShow(self(p)->gui,true);return true;}
static bool ghi(const clap_plugin*p){if(self(p)->gui)guiShow(self(p)->gui,false);return true;}
static const clap_plugin_gui GU={ga,gp,gc,gd,gs,gz,gr,gh,gj,gt,gpa,gtr,gti,gsh,ghi};
#endif
static const void*ext(const clap_plugin*,const char*i){if(!strcmp(i,CLAP_EXT_AUDIO_PORTS))return&AP;if(!strcmp(i,CLAP_EXT_NOTE_PORTS))return&NP;if(!strcmp(i,CLAP_EXT_PARAMS))return&PA;if(!strcmp(i,CLAP_EXT_STATE))return&ST;
#ifdef __APPLE__
  if(!strcmp(i,CLAP_EXT_GUI))return&GU;
#endif
  return nullptr;}
static void omt(const clap_plugin*){}

static uint32_t fc(const clap_plugin_factory*){load();return 1;}
static const clap_plugin_descriptor*fd(const clap_plugin_factory*,uint32_t i){load();return i?nullptr:&D;}
static const clap_plugin*fm(const clap_plugin_factory*,const clap_host*h,const char*id){load();if(strcmp(id,D.id))return nullptr;auto s=new P;s->h=h;s->moved.reserve(256);s->S.init(I,[h]{if(auto e=(const clap_host_params*)h->get_extension(h,CLAP_EXT_PARAMS))if(e->request_flush)e->request_flush(h);});
  s->pl={&D,s,init,destroy,activate,deactivate,startp,stopp,reset,process,ext,omt};return&s->pl;}
static const clap_plugin_factory FA={fc,fd,fm};
bool drb_init(const char*){load();return true;}
void drb_deinit(){}
const void*drb_factory(const char*i){return strcmp(i,CLAP_PLUGIN_FACTORY_ID)?nullptr:&FA;}
