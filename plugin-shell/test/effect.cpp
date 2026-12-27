// A tiny CLAP host for an effect: sends an impulse and noise through it and looks at what comes back
#include <clap/clap.h>
#include <dlfcn.h>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
static std::vector<clap_event_param_value> pv;
static uint32_t isz(const clap_input_events*){return pv.size();}static const clap_event_header*iget(const clap_input_events*,uint32_t i){return&pv[i].header;}static bool oput(const clap_output_events*,const clap_event_header*){return true;}
static const void*hx(const clap_host*,const char*){return nullptr;}static void no(const clap_host*){}
int main(int c,char**v){double sr=c>2?atof(v[2]):48000;int N=c>3?atoi(v[3]):256,bad=0;void*h=dlopen(v[1],RTLD_NOW|RTLD_LOCAL);if(!h){puts(dlerror());return 1;}auto e=(const clap_plugin_entry*)dlsym(h,"clap_entry");e->init(v[1]);auto f=(const clap_plugin_factory*)e->get_factory(CLAP_PLUGIN_FACTORY_ID);auto d=f->get_plugin_descriptor(f,0);
 clap_host H={CLAP_VERSION_INIT,nullptr,"test","","","1",hx,no,no,no};auto p=f->create_plugin(f,&H,d->id);p->init(p);printf("%s, %s\n",d->name,d->features[0]);auto ap=(const clap_plugin_audio_ports*)p->get_extension(p,CLAP_EXT_AUDIO_PORTS);auto la=(const clap_plugin_latency*)p->get_extension(p,CLAP_EXT_LATENCY);auto pa=(const clap_plugin_params*)p->get_extension(p,CLAP_EXT_PARAMS);
 printf("inputs %u, outputs %u, latency %d, parameters %u\n",ap->count(p,true),ap->count(p,false),la?(int)la->get(p):-1,pa->count(p));if(ap->count(p,true)!=1||!la)bad|=1;
 if(!p->activate(p,sr,1,N))return 2;p->start_processing(p);std::vector<float> L(N),R(N),A(N),B(N);float*o[2]={L.data(),R.data()},*i[2]={A.data(),B.data()};clap_audio_buffer O{},I{};O.data32=o;I.data32=i;O.channel_count=I.channel_count=2;clap_input_events in={nullptr,isz,iget};clap_output_events ou={nullptr,oput};
 clap_process q{};q.frames_count=N;q.audio_outputs=&O;q.audio_outputs_count=1;q.audio_inputs=&I;q.audio_inputs_count=1;q.in_events=&in;q.out_events=&ou;
 auto set=[&](const char*w,double x){clap_param_info P;for(uint32_t k=0;k<pa->count(p);k++){pa->get_info(p,k,&P);if(strstr(P.name,w)){clap_event_param_value m{};m.header={sizeof m,0,0,CLAP_EVENT_PARAM_VALUE,0};m.param_id=P.id;m.note_id=-1;m.port_index=-1;m.channel=-1;m.key=-1;m.value=x;pv.push_back(m);return;}}printf("no parameter %s\n",w);bad|=2;};
 double t=0;auto run=[&](double s,int k,const char*w){double a=0,b=0;long n=0,first=-1,z=0;for(double x=0;x<s*sr;x+=N){for(int j=0;j<N;j++,z++){A[j]=k==1?(z==1000?.8f:0):k==2?.3f*(rand()/(float)RAND_MAX-.5f)*2:0;B[j]=A[j];a+=A[j]*A[j];}p->process(p,&q);pv.clear();for(int j=0;j<N;j++){double y=L[j];if(!std::isfinite(y))bad|=4;b+=y*y;n++;if(first<0&&fabs(y)>.2)first=(long)(n-1);}}printf("%-34s in %.1f dB, out %.1f dB, first loud sample %ld\n",w,10*log10(a/n+1e-20),10*log10(b/n+1e-20),first);t=10*log10(b/n+1e-20);return first;};
 run(.5,0,"silence");if(t>-60)bad|=8;run(1.5,2,"noise, the effect");if(t<-50)bad|=16;run(1,0,"after");
 set("Mix",0);run(6,0,"silence, dry");long g=run(.5,1,"an impulse, dry");printf("latency measured %ld\n",g-1000);if(g-1000!=(long)la->get(p))bad|=32;
 p->stop_processing(p);p->deactivate(p);p->destroy(p);printf("result %d\n",bad);return bad;}
