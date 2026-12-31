#pragma once
// a small reader for the messages of the panel: arrays, texts, numbers
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <cstdio>
#include <string>
#include <vector>
struct Json{enum{NONE,NUM,STR,ARR}t=NONE;double n=0;std::string s;std::vector<Json> a;
 static void utf(std::string&o,unsigned c){if(c<0x80)o+=(char)c;else if(c<0x800){o+=(char)(0xc0|c>>6);o+=(char)(0x80|(c&63));}else if(c<0x10000){o+=(char)(0xe0|c>>12);o+=(char)(0x80|(c>>6&63));o+=(char)(0x80|(c&63));}else{o+=(char)(0xf0|c>>18);o+=(char)(0x80|(c>>12&63));o+=(char)(0x80|(c>>6&63));o+=(char)(0x80|(c&63));}}
 static void ws(const char*&p,const char*e){while(p<e&&(*p==' '||*p=='\n'||*p=='\r'||*p=='\t'))p++;}
 static bool text(const char*&p,const char*e,std::string&o){if(p>=e||*p!='"')return false;p++;auto hex=[&](unsigned&c){if(e-p<4)return false;c=0;for(int i=0;i<4;i++){char h=*p++;c=c*16+(h>='0'&&h<='9'?h-'0':h>='a'&&h<='f'?h-'a'+10:h>='A'&&h<='F'?h-'A'+10:0);}return true;};
  while(p<e&&*p!='"'){if(*p!='\\'){const char*q=p;while(p<e&&*p!='"'&&*p!='\\')p++;o.append(q,p);continue;}if(++p>=e)return false;char c=*p++;if(c=='n')o+='\n';else if(c=='t')o+='\t';else if(c=='r')o+='\r';else if(c=='b')o+='\b';else if(c=='f')o+='\f';else if(c=='u'){unsigned u,l;if(!hex(u))return false;if(u>=0xd800&&u<0xdc00&&e-p>=6&&p[0]=='\\'&&p[1]=='u'){p+=2;if(!hex(l))return false;u=0x10000+((u-0xd800)<<10)+(l-0xdc00);}utf(o,u);}else o+=c;}
  if(p>=e)return false;p++;return true;}
 static bool read(const char*&p,const char*e,Json&j,int deep=0){if(deep>12)return false;ws(p,e);if(p>=e)return false;
  if(*p=='"'){j.t=STR;return text(p,e,j.s);}
  if(*p=='['){j.t=ARR;p++;ws(p,e);if(p<e&&*p==']'){p++;return true;}for(;;){j.a.emplace_back();if(!read(p,e,j.a.back(),deep+1))return false;ws(p,e);if(p>=e)return false;if(*p==','){p++;continue;}if(*p==']'){p++;return true;}return false;}}
  if(*p=='{'){p++;ws(p,e);if(p<e&&*p=='}'){p++;return true;}for(;;){std::string k;Json v;ws(p,e);if(!text(p,e,k))return false;ws(p,e);if(p>=e||*p!=':')return false;p++;if(!read(p,e,v,deep+1))return false;ws(p,e);if(p>=e)return false;if(*p==','){p++;continue;}if(*p=='}'){p++;return true;}return false;}}
  auto word=[&](const char*w){size_t n=std::string(w).size();if((size_t)(e-p)>=n&&!std::string(p,n).compare(w)){p+=n;return true;}return false;};
  if(word("true")){j.t=NUM;j.n=1;return true;}if(word("false")){j.t=NUM;return true;}if(word("null"))return true;
  std::string x;while(p<e&&(isdigit((unsigned char)*p)||strchr("+-.eE",*p)))x+=*p++;if(x.empty())return false;j.t=NUM;j.n=strtod(x.c_str(),nullptr);return true;}
 static std::string quote(const std::string&s){std::string o="\"";char b[8];for(unsigned char c:s){if(c=='"'||c=='\\'){o+='\\';o+=(char)c;}else if(c<32){snprintf(b,sizeof b,"\\u%04x",c);o+=b;}else if(c=='<')o+="\\u003c";else o+=(char)c;}// the two line ends that JavaScript does not like in a text
  std::string r;for(size_t i=0;i<o.size();i++){if(i+2<o.size()&&(unsigned char)o[i]==0xe2&&(unsigned char)o[i+1]==0x80&&((unsigned char)o[i+2]==0xa8||(unsigned char)o[i+2]==0xa9)){r+=(unsigned char)o[i+2]==0xa8?"\\u2028":"\\u2029";i+=2;}else r+=o[i];}return r+"\"";}
};
