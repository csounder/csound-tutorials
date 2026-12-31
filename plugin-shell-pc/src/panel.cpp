#include <cstring>
#include "panel.h"
#include <algorithm>
#include <cmath>
#include <filesystem>
#include <fstream>
#include <sstream>
namespace fs=std::filesystem;
static fs::path U(const std::string&s){return fs::u8path(s);}
static std::string get(const std::string&p){std::ifstream f(U(p),std::ios::binary);std::stringstream s;s<<f.rdbuf();return s.str();}
static void set(const std::string&p,const std::string&t){std::error_code e;{std::ofstream f(U(p+".new"),std::ios::binary);f.write(t.data(),(std::streamsize)t.size());if(!f.flush())return;}fs::rename(U(p+".new"),U(p),e);}
std::string b64(const void*v,size_t n){static const char*A="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";auto p=(const unsigned char*)v;std::string o;o.reserve(n*4/3+4);for(size_t i=0;i<n;i+=3){unsigned x=p[i]<<16|(i+1<n?p[i+1]<<8:0)|(i+2<n?p[i+2]:0);o+=A[x>>18];o+=A[x>>12&63];o+=i+1<n?A[x>>6&63]:'=';o+=i+2<n?A[x&63]:'=';}return o;}
std::string unb64(const std::string&s){std::string o;o.reserve(s.size()*3/4);unsigned x=0;int k=0;for(char c:s){int v=c>='A'&&c<='Z'?c-'A':c>='a'&&c<='z'?c-'a'+26:c>='0'&&c<='9'?c-'0'+52:c=='+'?62:c=='/'?63:-1;if(v<0)continue;x=x<<6|v;if(++k==4){o+=(char)(x>>16);o+=(char)(x>>8);o+=(char)x;x=0;k=0;}}if(k==3){o+=(char)(x>>10);o+=(char)(x>>2);}else if(k==2)o+=(char)(x>>4);return o;}
static std::string num(const char*f,double v){if(!std::isfinite(v))v=0;char b[40];snprintf(b,sizeof b,f,v);for(char*c=b;*c;c++)if(*c==',')*c='.';return b;}
std::string Panel::html(){auto t=get(S->base+"/panel.html");return t.empty()?"<p style='font:16px sans-serif;padding:2em'>This plugin has no instrument.</p>":t;}
void Panel::keepOwn(){if(S->ownFile.empty())return;set(S->ownFile,S->ownText());}
std::string Panel::kept(){std::string r="[";for(auto&k:S->kept())r+=(r.size()>1?",":"")+std::string("[")+Json::quote(k[0])+","+Json::quote(k[1])+","+Json::quote(k[2])+"]";return r+"]";}
void Panel::showPanel(){gen=S->gen;auto I=S->I;if(I->lib)return;ready=false;auto id=I->id.substr(I->id.find_last_of('.')+1);for(auto&f:I->files)if(f.first=="panel.html")call("libPanel",Json::quote(id)+","+Json::quote(I->name)+","+Json::quote(I->about)+","+Json::quote(f.second));}
void Panel::message(const std::string&json,bool main){Json a;const char*p=json.data(),*e=p+json.size();if(!Json::read(p,e,a)||a.t!=Json::ARR||a.a.empty())return;auto&A=a.a;const std::string k=A[0].s;int n=(int)S->I->p.size();
 auto N=[&](size_t i){return i<A.size()&&A[i].t==Json::NUM?A[i].n:0.;};auto T=[&](size_t i){return i<A.size()&&A[i].t==Json::STR?A[i].s:std::string();};
 if(k=="open"){auto u=T(1);for(auto h:{"https://csound-tutorials.netlify.app/","https://csound.com/","https://commons.wikimedia.org/"})if(!u.compare(0,strlen(h),h)&&u.find_first_of(" \"'`\\\n\r<>|^")==std::string::npos&&open)open(u);return;}
 if(S->lib){auto sf=S->keep+(S->fx?"/effects.json":"/library.json");
  if(k=="store"){auto t=T(1);if(!t.empty()&&t.size()<2000000)set(sf,t);return;}
  if((k=="libready"||k=="kept"||k=="load")&&!main&&later){later(json);return;}
  if(k=="libready"){lib=true;ready=false;call("libInit","{\"kept\":"+kept()+",\"store\":"+Json::quote(get(sf))+",\"version\":1}");showPanel();return;}
  if(k=="kept"||k=="load"){std::string w;if(k=="kept")w=S->again(T(1));else{Files F;if(A.size()>1)for(auto&f:A[1].a)if(f.a.size()>2&&f.a[0].t==Json::STR&&f.a[1].t==Json::STR)F.push_back({f.a[0].s,f.a[2].n?unb64(f.a[1].s):f.a[1].s});std::sort(F.begin(),F.end());w=S->put(F);}bool ok=w.empty();
   if(ok){std::lock_guard<std::mutex> l(S->m);if(!S->ok)w="Csound could not start this instrument.";}call("libDone","{\"error\":"+Json::quote(w)+",\"kept\":"+kept()+"}");if(ok)showPanel();return;}}
 if(k=="tab"){auto d=unb64(T(2));if(d.size()>=4&&d.size()<=8000000){std::vector<float> v(d.size()/4);memcpy(v.data(),d.data(),v.size()*4);for(auto&x:v)if(!std::isfinite(x))x=0;S->table((int)N(1),std::move(v));}return;}
 if(k=="chan"){if(!T(1).empty()&&std::isfinite(N(2)))S->channel(T(1),N(2));return;}
 if(k=="watch"){std::vector<std::string> v;if(A.size()>1)for(auto&x:A[1].a)if(x.t==Json::STR&&x.s.size()<40)v.push_back(x.s);S->look(v);return;}
 if(k=="ready"){{std::lock_guard<std::mutex> l(S->om);S->ownOut=!S->own.empty()||!S->chan.empty();}ready=first=true;last.assign(n,-1);memset(keys,0,128);return;}
 Edit x;if(k=="m"){x.i=-1;x.a=(int)N(1)&255;x.b=(int)N(2)&127;x.c=(int)N(3)&127;}
 else{x.i=(int)N(1);if(x.i<0||x.i>=n||last.size()!=(size_t)n)return;if(k=="cc"){int c=(int)N(2);x.kind=3;x.a=c<0||c>127?-1:c;S->ccof[x.i]=x.a;S->edits.push(x);return;}if(k=="p"){double v=N(2);if(!std::isfinite(v))return;v=fmin(1,fmax(0,v));x.kind=1;x.v=v;S->v[x.i]=v;last[x.i]=v;}else if(k=="b")x.kind=0;else if(k=="e")x.kind=2;else return;}
 S->edits.push(x);if(S->wake)S->wake();}
void Panel::ownings(){S->sweep();bool out,neu;std::string T,C;{std::lock_guard<std::mutex> l(S->om);out=S->ownOut;S->ownOut=false;neu=S->ownNew;if(out){for(auto&o:S->own)T+=(T.empty()?"\"":",\"")+std::to_string(o.first)+"\":\""+b64(o.second.data(),o.second.size()*4)+"\"";for(auto&c:S->chan)C+=(C.empty()?"":",")+Json::quote(c.first)+":"+num("%.9g",c.second);}}
 if(out)call("hostOwn","{\"tab\":{"+T+"},\"chan\":{"+C+"}}");
 if(neu){still=0;{std::lock_guard<std::mutex> l(S->om);S->ownNew=false;}dirty=true;}else if(dirty&&++still>45){dirty=false;keepOwn();}}
void Panel::tick(){if(lib&&gen!=S->gen)showPanel();if(!ready)return;ownings();std::string s="self.hostTick&&hostTick({vu:["+num("%.5f",S->vu[0].load())+","+num("%.5f",S->vu[1].load())+"],p:[";size_t np=S->I->p.size();if(last.size()!=np)last.assign(np,-1);
 for(size_t i=0;i<np;i++){double v=S->v[i];if(v!=last[i]){last[i]=v;s+=std::to_string(i)+","+num("%.7g",v)+",";}}s+="],k:[";
 for(int i=0;i<128;i++){uint8_t k=S->keys[i];if(k!=keys[i]){keys[i]=k;s+=std::to_string(i)+","+std::to_string(k)+",";}}s+="],c:[";std::array<int,2> c;while(S->cc.pop(c))s+=std::to_string(c[0])+","+std::to_string(c[1])+",";s+="]";
 {size_t w;{std::lock_guard<std::mutex> l(S->om);w=S->watch.size();}if(w){s+=",w:[";for(size_t i=0;i<w&&i<WATCH;i++)s+=num("%.6g",S->seen[i].load())+",";s+="]";}}
 if(first){first=false;s+=",cc:[";for(size_t i=0;i<np;i++)s+=std::to_string(S->ccof[i].load())+",";s+="]";}eval(s+"})");}
