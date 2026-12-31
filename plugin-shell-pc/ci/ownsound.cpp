#include <clap/clap.h>
#include <windows.h>
#include <cmath>
#include <cstdio>
#include <cstring>
#include <string>
#include <vector>
static std::vector<clap_event_midi> ev;static uint32_t isz(const clap_input_events*){return ev.size();}static const clap_event_header*iget(const clap_input_events*,uint32_t i){return &ev[i].header;}static bool oput(const clap_output_events*,const clap_event_header*){return true;}
static const void*hx(const clap_host*,const char*){return nullptr;}static void no(const clap_host*){}
static std::string st;static size_t at=0;static int64_t wr(const clap_ostream*,const void*b,uint64_t n){st.append((const char*)b,n);return n;}static int64_t rd(const clap_istream*,void*b,uint64_t n){n=std::min<uint64_t>(n,st.size()-at);memcpy(b,st.data()+at,n);at+=n;return n;}
int main(int c,char**v){auto h=LoadLibraryA(v[1]);if(!h){printf("no dll %lu\n",GetLastError());return 1;}int tab=atoi(v[2]),len=atoi(v[3]);std::string par=v[4];auto e=(const clap_plugin_entry*)(void*)GetProcAddress(h,"clap_entry");e->init(v[1]);auto f=(const clap_plugin_factory*)e->get_factory(CLAP_PLUGIN_FACTORY_ID);auto d=f->get_plugin_descriptor(f,0);clap_host H={CLAP_VERSION_INIT,nullptr,"t","","","1",hx,no,no,no};
 for(int turn=0;turn<3;turn++){auto p=f->create_plugin(f,&H,d->id);p->init(p);auto ss=(const clap_plugin_state*)p->get_extension(p,CLAP_EXT_STATE);if(turn){if(turn==1){st="drbS1\n1\t1\n"+std::to_string(tab)+"\t"+std::to_string(len)+"\n";for(int i=0;i<len;i++){int x=(int)(sin(i*261.6*6.2831853/44100)*28000);if(tab==320)x=(i/((len)/200)%7==0)?30000:0;st+=(char)(x&255);st+=(char)(x>>8&255);}st+="ulen\t1.5\ndrb1\n"+par+"\t1\t-1\n";}at=0;clap_istream is={nullptr,rd};printf("load %d ",ss->load(p,&is));}
  else{st="drb1\n"+par+"\t1\t-1\n";at=0;clap_istream is={nullptr,rd};ss->load(p,&is);}
  if(!p->activate(p,48000,1,256))return 2;p->start_processing(p);float L[256],R[256],*ch[2]={L,R};clap_audio_buffer B{};B.data32=ch;B.channel_count=2;clap_input_events in={nullptr,isz,iget};clap_output_events ou={nullptr,oput};clap_process q{};q.frames_count=256;q.audio_outputs=&B;q.audio_outputs_count=1;q.in_events=&in;q.out_events=&ou;
  for(int i=0;i<100;i++)p->process(p,&q);clap_event_midi m{};m.header={sizeof m,0,0,CLAP_EVENT_MIDI,0};m.data[0]=0x90;m.data[1]=60;m.data[2]=110;ev.push_back(m);double s=0;for(int i=0;i<300;i++){p->process(p,&q);ev.clear();for(float x:L)s+=x*x;}printf("turn %d rms %.5f",turn,sqrt(s/76800));
  st.clear();clap_ostream os={nullptr,wr};ss->save(p,&os);printf(" state %zu\n",st.size());p->stop_processing(p);p->deactivate(p);p->destroy(p);}}
