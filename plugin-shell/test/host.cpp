// A tiny CLAP host for the test: loads the shell, plays notes, moves a control, saves and loads the state
#include <clap/clap.h>
#include <dlfcn.h>
#include <cmath>
#include <chrono>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>
static std::vector<clap_event_midi> ev;static std::vector<clap_event_param_value> pv;static int out=0;
static uint32_t isz(const clap_input_events*){return ev.size()+pv.size();}
static const clap_event_header*iget(const clap_input_events*,uint32_t i){return i<pv.size()?&pv[i].header:&ev[i-pv.size()].header;}
static bool oput(const clap_output_events*,const clap_event_header*){out++;return true;}
static const void*hx(const clap_host*,const char*){return nullptr;}static void no(const clap_host*){}
static std::string st;static size_t at=0;
static int64_t wr(const clap_ostream*,const void*b,uint64_t n){st.append((const char*)b,n);return n;}
static int64_t rd(const clap_istream*,void*b,uint64_t n){n=std::min<uint64_t>(n,st.size()-at);memcpy(b,st.data()+at,n);at+=n;return n;}
int main(int c,char**v){double sr=c>2?atof(v[2]):48000;int N=c>3?atoi(v[3]):512;void*h=dlopen(v[1],RTLD_NOW|RTLD_LOCAL);if(!h){puts(dlerror());return 1;}auto e=(const clap_plugin_entry*)dlsym(h,"clap_entry");e->init(v[1]);auto f=(const clap_plugin_factory*)e->get_factory(CLAP_PLUGIN_FACTORY_ID);auto d=f->get_plugin_descriptor(f,0);printf("%s | %s | %s\n",d->id,d->name,d->vendor);
 clap_host H={CLAP_VERSION_INIT,nullptr,"test","","","1",hx,no,no,no};auto p=f->create_plugin(f,&H,d->id);p->init(p);auto pa=(const clap_plugin_params*)p->get_extension(p,CLAP_EXT_PARAMS);auto ss=(const clap_plugin_state*)p->get_extension(p,CLAP_EXT_STATE);uint32_t n=pa->count(p);printf("%u parameters\n",n);
 clap_param_info I;for(uint32_t i=0;i<n;i++){pa->get_info(p,i,&I);double x;pa->get_value(p,I.id,&x);char t[64];pa->value_to_text(p,I.id,x,t,64);double y=-1;bool ok=pa->text_to_value(p,I.id,t,&y);char t2[64];pa->value_to_text(p,I.id,y,t2,64);if(i<5)printf("  %s / %s = %s\n",I.module,I.name,t);if(!ok||strcmp(t,t2))printf("  TEXT %s: %s %s\n",I.name,t,t2);}
 auto t0=std::chrono::steady_clock::now();if(!p->activate(p,sr,1,N))return 2;p->start_processing(p);printf("start %.0f ms\n",std::chrono::duration<double,std::milli>(std::chrono::steady_clock::now()-t0).count());
 std::vector<float> L(N),R(N);float*ch[2]={L.data(),R.data()};clap_audio_buffer B{};B.data32=ch;B.channel_count=2;clap_input_events in={nullptr,isz,iget};clap_output_events ou={nullptr,oput};clap_process q{};q.frames_count=N;q.audio_outputs=&B;q.audio_outputs_count=1;q.in_events=&in;q.out_events=&ou;
 auto midi=[&](int a,int b,int c){clap_event_midi m{};m.header={sizeof m,0,0,CLAP_EVENT_MIDI,0};m.data[0]=a;m.data[1]=b;m.data[2]=c;ev.push_back(m);};
 auto run=[&](double s){double e=0,k=0;long c=0;auto t=std::chrono::steady_clock::now();for(double x=0;x<s*sr;x+=N){p->process(p,&q);ev.clear();pv.clear();for(int i=0;i<N;i++){e+=L[i]*L[i]+R[i]*R[i];k=std::max(k,(double)std::max(fabsf(L[i]),fabsf(R[i])));c+=2;}}double u=std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count();printf("   rms %.4f peak %.3f  cpu %.0f%%\n",sqrt(e/c),k,100*u/s);return sqrt(e/c);};
 printf("silence");double a=run(.5);midi(0x90,60,110);midi(0x90,64,110);midi(0x90,67,110);printf("chord  ");double b=run(1.5);midi(0x80,60,0);midi(0x80,64,0);midi(0x80,67,0);run(.5);printf("after  ");double z=run(4);
 midi(0xb0,23,20);run(.1);double cut=-1;for(uint32_t i=0;i<n;i++){pa->get_info(p,i,&I);if(strstr(I.name,"utoff")){pa->get_value(p,I.id,&cut);printf("CC 23: %s %.3f, %d events to the host\n",I.name,cut,out);}}
 clap_ostream os={nullptr,wr};ss->save(p,&os);auto p2=f->create_plugin(f,&H,d->id);p2->init(p2);clap_istream is={nullptr,rd};bool ok=ss->load(p2,&is);int bad=0;for(uint32_t i=0;i<n;i++){pa->get_info(p,i,&I);double x,y;pa->get_value(p,I.id,&x);pa->get_value(p2,I.id,&y);if(fabs(x-y)>1e-6)bad++;}printf("state %zu bytes, %s, %d differ\n",st.size(),ok?"loaded":"NOT LOADED",bad);p2->activate(p2,44100,1,N);p2->deactivate(p2);p2->destroy(p2);p->stop_processing(p);p->deactivate(p);p->activate(p,44100,1,N);midi(0x90,60,100);printf("again  ");run(.5);p->deactivate(p);p->destroy(p);e->deinit();return a<.01&&b>.003&&bad==0&&ok?0:3;}
