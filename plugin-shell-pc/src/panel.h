#pragma once
// The panel for Windows and Linux: what the page sends, and what the plugin answers. The same messages as in gui.mm on the Mac
#include "shell.h"
#include "json.h"
struct Panel{Shared*S;std::function<void(const std::string&)> eval;std::function<void(const std::string&)> open;
 // for messages that may change the instrument: they wait for the main thread. Without it, they run at once
 std::function<void(std::string)> later;
 std::vector<double> last;uint8_t keys[128]={};bool ready=false,first=false,lib=false,dirty=false;int gen=0,still=0;
 explicit Panel(Shared*s):S(s){}
 std::string html();void message(const std::string&json,bool main);void tick();void keepOwn();void showPanel();void call(const std::string&f,const std::string&args){eval("self."+f+"&&"+f+"("+args+")");}std::string kept();void ownings();};
std::string b64(const void*p,size_t n);std::string unb64(const std::string&s);
static const char*const PANEL_URL="https://csound-tutorials.netlify.app/catalog/studio/";
