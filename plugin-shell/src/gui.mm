// The window: the panel of the Library in a web view. JavaScript sends ['p',n,value], ['b',n], ['e',n], ['m',a,b,c]; the plugin answers with hostTick(...)
#import <Cocoa/Cocoa.h>
#import <WebKit/WebKit.h>
#include "shell.h"
#include <algorithm>
#include <cmath>
#include <cstdlib>
// class names must differ in every plugin that a host loads: the address of this file's data makes them so
@protocol DrbPost - (void)drbPost:(id)b; @end
struct Gui{Shared*S;NSView*box;WKWebView*web;NSTimer*t;id han;std::vector<double> last;uint8_t keys[128];bool ready=false,first=false,lib=false;int gen=0;};
static NSString*str(const std::string&s){NSString*t=[[NSString alloc]initWithBytes:s.data() length:s.size() encoding:NSUTF8StringEncoding];return t?t:@"";}
// calls a function of the page with these arguments
static void call(Gui*g,NSString*f,NSArray*a){NSData*d=[NSJSONSerialization dataWithJSONObject:a options:0 error:nil];if(d)[g->web evaluateJavaScript:[NSString stringWithFormat:@"self.%@&&%@(...%@)",f,f,[[NSString alloc]initWithData:d encoding:NSUTF8StringEncoding]] completionHandler:nil];}
static NSArray*kept(Gui*g){NSMutableArray*r=[NSMutableArray array];for(auto&k:g->S->kept())[r addObject:@[str(k[0]),str(k[1]),str(k[2])]];return r;}
// the Library plugin: the panel of the instrument of now goes into the page
static void showPanel(Gui*g){g->gen=g->S->gen;auto I=g->S->I;if(I->lib)return;g->ready=false;std::string id=I->id.substr(I->id.find_last_of('.')+1);for(auto&f:I->files)if(f.first=="panel.html")call(g,@"libPanel",@[str(id),str(I->name),str(I->about),str(f.second)]);}
static void post(Gui*g,id body){if(![body isKindOfClass:[NSArray class]]||[body count]<1)return;NSArray*a=body;NSString*k=[a[0] description];auto num=[&](NSUInteger i){return i<a.count&&[a[i] respondsToSelector:@selector(doubleValue)]?[a[i] doubleValue]:0.;};int n=(int)g->S->I->p.size();
 // a link in the panel: the home of Csound, the Library, and the source of a photo open in the browser. Nothing else does
 if([k isEqualToString:@"open"]){NSURL*u=a.count>1&&[a[1] isKindOfClass:[NSString class]]?[NSURL URLWithString:a[1]]:nil;if([u.scheme isEqualToString:@"https"]&&[@[@"csound-tutorials.netlify.app",@"csound.com",@"commons.wikimedia.org"] containsObject:u.host])[[NSWorkspace sharedWorkspace]openURL:u];return;}
 if(g->S->lib){auto text=[&](NSUInteger i){NSString*t=i<a.count&&[a[i] isKindOfClass:[NSString class]]?a[i]:@"";const char*u=[t UTF8String];return std::string(u?u:"");};NSString*sf=[str(g->S->keep) stringByAppendingPathComponent:g->S->fx?@"effects.json":@"library.json"];
  if([k isEqualToString:@"libready"]){NSString*t=[NSString stringWithContentsOfFile:sf encoding:NSUTF8StringEncoding error:nil];g->lib=true;g->ready=false;call(g,@"libInit",@[@{@"kept":kept(g),@"store":t?t:@"",@"version":@1}]);showPanel(g);return;}
  if([k isEqualToString:@"store"]){if(a.count>1&&[a[1] isKindOfClass:[NSString class]]&&[a[1] length]<2000000)[a[1] writeToFile:sf atomically:YES encoding:NSUTF8StringEncoding error:nil];return;}
  if([k isEqualToString:@"kept"]||[k isEqualToString:@"load"]){std::string e;if([k isEqualToString:@"kept"])e=g->S->again(text(1));else{Files F;if(a.count>1&&[a[1] isKindOfClass:[NSArray class]])for(NSArray*f in a[1]){if(![f isKindOfClass:[NSArray class]]||f.count<3||![f[0] isKindOfClass:[NSString class]]||![f[1] isKindOfClass:[NSString class]])continue;std::string n([f[0] UTF8String]);if([f[2] boolValue]){NSData*d=[[NSData alloc]initWithBase64EncodedString:f[1] options:0];if(d)F.push_back({n,std::string((const char*)d.bytes,d.length)});}else{NSData*d=[f[1] dataUsingEncoding:NSUTF8StringEncoding];F.push_back({n,std::string((const char*)d.bytes,d.length)});}}std::sort(F.begin(),F.end());e=g->S->put(F);}
   NSString*w=@"";if(e.empty()){std::lock_guard<std::mutex> l(g->S->m);if(!g->S->ok)w=@"Csound could not start this instrument.";}if(!e.empty())w=str(e);call(g,@"libDone",@[@{@"error":w,@"kept":kept(g)}]);if(e.empty())showPanel(g);return;}}
 if([k isEqualToString:@"ready"]){g->ready=g->first=true;g->last.assign(n,-1);memset(g->keys,0,128);return;}
 Edit e;if([k isEqualToString:@"m"]){e.i=-1;e.a=(int)num(1)&255;e.b=(int)num(2)&127;e.c=(int)num(3)&127;}
 else{e.i=(int)num(1);if(e.i<0||e.i>=n)return;if([k isEqualToString:@"cc"]){int c=(int)num(2);e.kind=3;e.a=c<0||c>127?-1:c;g->S->ccof[e.i]=e.a;g->S->edits.push(e);return;}if([k isEqualToString:@"p"]){double v=num(2);if(!std::isfinite(v))return;v=fmin(1,fmax(0,v));e.kind=1;e.v=v;g->S->v[e.i]=v;g->last[e.i]=v;}else e.kind=[k isEqualToString:@"b"]?0:2;}
 g->S->edits.push(e);if(g->S->wake)g->S->wake();}
static void tick(Gui*g){if(g->lib&&g->gen!=g->S->gen)showPanel(g);if(!g->ready)return;NSMutableString*s=[NSMutableString stringWithFormat:@"self.hostTick&&hostTick({vu:[%.5f,%.5f],p:[",g->S->vu[0].load(),g->S->vu[1].load()];
 size_t np=g->S->I->p.size();if(g->last.size()!=np)g->last.assign(np,-1);for(size_t i=0;i<g->last.size();i++){double v=g->S->v[i];if(v!=g->last[i]){g->last[i]=v;[s appendFormat:@"%zu,%.7g,",i,v];}}[s appendString:@"],k:["];
 for(int i=0;i<128;i++){uint8_t k=g->S->keys[i];if(k!=g->keys[i]){g->keys[i]=k;[s appendFormat:@"%d,%d,",i,k];}}[s appendString:@"],c:["];std::array<int,2> c;while(g->S->cc.pop(c))[s appendFormat:@"%d,%d,",c[0],c[1]];[s appendString:@"]"];if(g->first){g->first=false;[s appendString:@",cc:["];for(size_t i=0;i<np;i++)[s appendFormat:@"%d,",g->S->ccof[i].load()];[s appendString:@"]"];}[s appendString:@"})"];
 [g->web evaluateJavaScript:s completionHandler:nil];}
#include <objc/runtime.h>
static Class handlerClass(){static Class c=nil;if(c)return c;char n[64];snprintf(n,sizeof n,"DrbHandler_%p",(void*)&handlerClass);c=objc_allocateClassPair([NSObject class],n,0);class_addIvar(c,"g",sizeof(void*),3,"^v");
 class_addMethod(c,@selector(userContentController:didReceiveScriptMessage:),imp_implementationWithBlock(^(id me,WKUserContentController*,WKScriptMessage*m){Gui*g=*(Gui**)((char*)(__bridge void*)me+ivar_getOffset(class_getInstanceVariable(object_getClass(me),"g")));if(g)post(g,m.body);}),"v@:@@");
 class_addProtocol(c,@protocol(WKScriptMessageHandler));objc_registerClassPair(c);return c;}
void*guiCreate(Shared*S,int w,int h){@autoreleasepool{Gui*g=new Gui;g->S=S;memset(g->keys,0,128);NSRect r=NSMakeRect(0,0,w,h);g->box=[[NSView alloc]initWithFrame:r];WKWebViewConfiguration*c=[WKWebViewConfiguration new];
 g->han=[handlerClass() new];*(Gui**)((char*)(__bridge void*)g->han+ivar_getOffset(class_getInstanceVariable([g->han class],"g")))=g;[c.userContentController addScriptMessageHandler:g->han name:@"host"];
 g->web=[[WKWebView alloc]initWithFrame:r configuration:c];g->web.autoresizingMask=NSViewWidthSizable|NSViewHeightSizable;[g->box addSubview:g->web];
 NSString*p=[NSString stringWithUTF8String:(S->base+"/panel.html").c_str()],*t=[NSString stringWithContentsOfFile:p encoding:NSUTF8StringEncoding error:nil];
 [g->web loadHTMLString:t?t:@"<p style='font:16px sans-serif;padding:2em'>This shell has no instrument.</p>" baseURL:[NSURL URLWithString:@"https://csound-tutorials.netlify.app/catalog/studio/"]];
 g->t=[NSTimer timerWithTimeInterval:1./30 repeats:YES block:^(NSTimer*){tick(g);}];[[NSRunLoop mainRunLoop]addTimer:g->t forMode:NSRunLoopCommonModes];
 // for the test on GitHub: run a script in the panel, print its answer, and take a picture
 if(const char*j=getenv("DRB_JS")){NSString*q=str(j);WKWebView*w=g->web;auto sec=[](const char*n,int d){const char*x=getenv(n);return dispatch_time(DISPATCH_TIME_NOW,(int64_t)(x?atoi(x):d)*NSEC_PER_SEC);};
  void(^shot)(void)=^{if(const char*o=getenv("DRB_SHOT")){NSString*f=str(o);[w takeSnapshotWithConfiguration:nil completionHandler:^(NSImage*i,NSError*){[[[NSBitmapImageRep imageRepWithData:i.TIFFRepresentation]representationUsingType:NSBitmapImageFileTypePNG properties:@{}]writeToFile:f atomically:YES];NSLog(@"DRB_SHOT");}];}};
  dispatch_after(sec("DRB_WAIT",5),dispatch_get_main_queue(),^{[w evaluateJavaScript:q completionHandler:^(id r,NSError*e){NSLog(@"DRB_JS %@ %@",r,e);if(!getenv("DRB_JS2"))shot();}];});
  if(const char*k=getenv("DRB_JS2")){NSString*q2=str(k);dispatch_after(sec("DRB_WAIT2",20),dispatch_get_main_queue(),^{[w evaluateJavaScript:q2 completionHandler:^(id r,NSError*e){NSLog(@"DRB_JS2 %@ %@",r,e);shot();}];});}}
 return g;}}
void guiDestroy(void*x){@autoreleasepool{Gui*g=(Gui*)x;[g->t invalidate];[g->web.configuration.userContentController removeScriptMessageHandlerForName:@"host"];*(Gui**)((char*)(__bridge void*)g->han+ivar_getOffset(class_getInstanceVariable([g->han class],"g")))=nullptr;[g->web stopLoading];[g->web removeFromSuperview];[g->box removeFromSuperview];g->web=nil;g->box=nil;g->han=nil;g->t=nil;delete g;}}
void guiSize(void*x,int w,int h){[((Gui*)x)->box setFrameSize:NSMakeSize(w,h)];}
void guiParent(void*x,void*v){NSView*p=(__bridge NSView*)v;[p addSubview:((Gui*)x)->box];}
void guiShow(void*x,bool b){((Gui*)x)->box.hidden=!b;}
