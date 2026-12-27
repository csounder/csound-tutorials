// The window: the panel of the Library in a web view. JavaScript sends ['p',n,value], ['b',n], ['e',n], ['m',a,b,c]; the plugin answers with hostTick(...)
#import <Cocoa/Cocoa.h>
#import <WebKit/WebKit.h>
#include "shell.h"
#include <cmath>
// class names must differ in every plugin that a host loads: the address of this file's data makes them so
@protocol DrbPost - (void)drbPost:(id)b; @end
struct Gui{Shared*S;NSView*box;WKWebView*web;NSTimer*t;id han;std::vector<double> last;uint8_t keys[128];bool ready=false,first=false;};
static void post(Gui*g,id body){if(![body isKindOfClass:[NSArray class]]||[body count]<1)return;NSArray*a=body;NSString*k=[a[0] description];auto num=[&](NSUInteger i){return i<a.count&&[a[i] respondsToSelector:@selector(doubleValue)]?[a[i] doubleValue]:0.;};int n=(int)instrument().p.size();
 if([k isEqualToString:@"ready"]){g->ready=g->first=true;g->last.assign(n,-1);memset(g->keys,0,128);return;}
 Edit e;if([k isEqualToString:@"m"]){e.i=-1;e.a=(int)num(1)&255;e.b=(int)num(2)&127;e.c=(int)num(3)&127;}
 else{e.i=(int)num(1);if(e.i<0||e.i>=n)return;if([k isEqualToString:@"cc"]){int c=(int)num(2);e.kind=3;e.a=c<0||c>127?-1:c;g->S->ccof[e.i]=e.a;g->S->edits.push(e);return;}if([k isEqualToString:@"p"]){double v=num(2);if(!std::isfinite(v))return;v=fmin(1,fmax(0,v));e.kind=1;e.v=v;g->S->v[e.i]=v;g->last[e.i]=v;}else e.kind=[k isEqualToString:@"b"]?0:2;}
 g->S->edits.push(e);if(g->S->wake)g->S->wake();}
static void tick(Gui*g){if(!g->ready)return;NSMutableString*s=[NSMutableString stringWithFormat:@"self.hostTick&&hostTick({vu:[%.5f,%.5f],p:[",g->S->vu[0].load(),g->S->vu[1].load()];
 if(g->last.size()!=g->S->v.size())g->last.assign(g->S->v.size(),-1);for(size_t i=0;i<g->last.size();i++){double v=g->S->v[i];if(v!=g->last[i]){g->last[i]=v;[s appendFormat:@"%zu,%.7g,",i,v];}}[s appendString:@"],k:["];
 for(int i=0;i<128;i++){uint8_t k=g->S->keys[i];if(k!=g->keys[i]){g->keys[i]=k;[s appendFormat:@"%d,%d,",i,k];}}[s appendString:@"],c:["];std::array<int,2> c;while(g->S->cc.pop(c))[s appendFormat:@"%d,%d,",c[0],c[1]];[s appendString:@"]"];if(g->first){g->first=false;[s appendString:@",cc:["];for(auto&c:g->S->ccof)[s appendFormat:@"%d,",c.load()];[s appendString:@"]"];}[s appendString:@"})"];
 [g->web evaluateJavaScript:s completionHandler:nil];}
#include <objc/runtime.h>
static Class handlerClass(){static Class c=nil;if(c)return c;char n[64];snprintf(n,sizeof n,"DrbHandler_%p",(void*)&handlerClass);c=objc_allocateClassPair([NSObject class],n,0);class_addIvar(c,"g",sizeof(void*),3,"^v");
 class_addMethod(c,@selector(userContentController:didReceiveScriptMessage:),imp_implementationWithBlock(^(id me,WKUserContentController*,WKScriptMessage*m){Gui*g=*(Gui**)((char*)(__bridge void*)me+ivar_getOffset(class_getInstanceVariable(object_getClass(me),"g")));if(g)post(g,m.body);}),"v@:@@");
 class_addProtocol(c,@protocol(WKScriptMessageHandler));objc_registerClassPair(c);return c;}
void*guiCreate(Shared*S,int w,int h){@autoreleasepool{Gui*g=new Gui;g->S=S;memset(g->keys,0,128);NSRect r=NSMakeRect(0,0,w,h);g->box=[[NSView alloc]initWithFrame:r];WKWebViewConfiguration*c=[WKWebViewConfiguration new];
 g->han=[handlerClass() new];*(Gui**)((char*)(__bridge void*)g->han+ivar_getOffset(class_getInstanceVariable([g->han class],"g")))=g;[c.userContentController addScriptMessageHandler:g->han name:@"host"];
 g->web=[[WKWebView alloc]initWithFrame:r configuration:c];g->web.autoresizingMask=NSViewWidthSizable|NSViewHeightSizable;[g->box addSubview:g->web];
 NSString*p=[NSString stringWithUTF8String:(instrument().dir+"/panel.html").c_str()],*t=[NSString stringWithContentsOfFile:p encoding:NSUTF8StringEncoding error:nil];
 [g->web loadHTMLString:t?t:@"<p style='font:16px sans-serif;padding:2em'>This shell has no instrument.</p>" baseURL:[NSURL URLWithString:@"https://csound-tutorials.netlify.app/catalog/studio/"]];
 g->t=[NSTimer timerWithTimeInterval:1./30 repeats:YES block:^(NSTimer*){tick(g);}];[[NSRunLoop mainRunLoop]addTimer:g->t forMode:NSRunLoopCommonModes];
 // for the test on GitHub: run a script in the panel, print its answer, and take a picture
 if(const char*j=getenv("DRB_JS")){NSString*q=[NSString stringWithUTF8String:j];WKWebView*w=g->web;dispatch_after(dispatch_time(DISPATCH_TIME_NOW,5*NSEC_PER_SEC),dispatch_get_main_queue(),^{[w evaluateJavaScript:q completionHandler:^(id r,NSError*e){NSLog(@"DRB_JS %@ %@",r,e);if(const char*o=getenv("DRB_SHOT")){NSString*f=[NSString stringWithUTF8String:o];[w takeSnapshotWithConfiguration:nil completionHandler:^(NSImage*i,NSError*){[[[NSBitmapImageRep imageRepWithData:i.TIFFRepresentation]representationUsingType:NSBitmapImageFileTypePNG properties:@{}]writeToFile:f atomically:YES];NSLog(@"DRB_SHOT");}];}}];});}
 return g;}}
void guiDestroy(void*x){@autoreleasepool{Gui*g=(Gui*)x;[g->t invalidate];[g->web.configuration.userContentController removeScriptMessageHandlerForName:@"host"];*(Gui**)((char*)(__bridge void*)g->han+ivar_getOffset(class_getInstanceVariable([g->han class],"g")))=nullptr;[g->web stopLoading];[g->web removeFromSuperview];[g->box removeFromSuperview];g->web=nil;g->box=nil;g->han=nil;g->t=nil;delete g;}}
void guiSize(void*x,int w,int h){[((Gui*)x)->box setFrameSize:NSMakeSize(w,h)];}
void guiParent(void*x,void*v){NSView*p=(__bridge NSView*)v;[p addSubview:((Gui*)x)->box];}
void guiShow(void*x,bool b){((Gui*)x)->box.hidden=!b;}
