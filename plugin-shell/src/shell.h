#pragma once
#include <clap/clap.h>
#include <array>
#include <atomic>
#include <functional>
#include <memory>
#include <mutex>
#include <string>
#include <vector>
struct Param{std::string ch,module,name;double def=0;int steps=0,cc=-1;std::vector<std::string> text;uint32_t id=0;};
typedef std::vector<std::pair<std::string,std::string>> Files; // name, contents
struct Instrument{std::string dir,id,name,vendor,version,about,url;std::vector<Param> p;bool lib=false,fx=false;Files files;};
enum{SLOTS=64,MOST=512}; // the Library plugin: parameters that the host sees (Live lists up to 64 by itself), and faders that a panel can have
// i>=0: a control (kind 0 the hand takes it, 1 a value, 2 the hand lets go, 3 its CC number); i<0: a MIDI message
struct Edit{int i=0,kind=0;double v=0;int a=0,b=0,c=0;};
template<class T,int N>struct Fifo{std::array<T,N> d;std::atomic<unsigned> w{0},r{0};bool push(const T&x){auto a=w.load();if(a-r.load()>=N)return false;d[a%N]=x;w.store(a+1);return true;}bool pop(T&x){auto a=r.load();if(a==w.load())return false;x=d[a%N];r.store(a+1);return true;}};
// what the sound and the window share
struct Shared{std::vector<std::atomic<int>> ccof;std::vector<std::atomic<double>> v;Fifo<Edit,1024> edits;Fifo<std::array<int,2>,256> cc;std::atomic<float> vu[2];std::atomic<uint8_t> keys[128];std::function<void()> wake;std::mutex m;std::string log;bool ok=true;
 // only for the main thread: the instrument of now, and for the Library plugin a way to put in another one
 std::shared_ptr<Instrument> I;bool lib=false,fx=false;int gen=0;std::string base;std::function<std::string(Files&)> put;std::function<std::string(const std::string&)> again;std::function<std::vector<std::array<std::string,3>>()> kept;std::string keep;
 void init(std::shared_ptr<Instrument> i,std::function<void()> f){lib=i->lib;fx=i->fx;base=i->dir;size_t n=lib?(size_t)MOST:i->p.size();std::vector<std::atomic<double>> a(n);v.swap(a);std::vector<std::atomic<int>> k(n);ccof.swap(k);take(i);vu[0]=vu[1]=0;for(auto&k:keys)k=0;wake=std::move(f);}
 void take(std::shared_ptr<Instrument> i){I=i;for(size_t j=0;j<v.size();j++){v[j]=j<i->p.size()?i->p[j].def:0;ccof[j]=j<i->p.size()?i->p[j].cc:-1;}}
 void key(int k,bool on){keys[k&127]=on;}
 void setLog(const std::string&s,bool o){std::lock_guard<std::mutex> g(m);log=s;ok=o;}};
#ifdef __APPLE__
void*guiCreate(Shared*,int w,int h);void guiDestroy(void*);void guiSize(void*,int w,int h);void guiParent(void*,void*nsview);void guiShow(void*,bool);
#endif
bool drb_init(const char*);void drb_deinit();const void*drb_factory(const char*);
