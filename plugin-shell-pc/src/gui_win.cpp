// The Windows side of the window: the panel in WebView2, which comes with Windows 11 and with Edge
#define WEBVIEW_MSWEBVIEW2_BUILTIN_IMPL 1
#define WEBVIEW_MSWEBVIEW2_EXPLICIT_LINK 1
#include "webview.h"
#include "panel.h"
#include <shellapi.h>
#include <shlwapi.h>
#include <atomic>
#include <algorithm>
std::string drbHere();
static std::wstring W(const std::string&s){int n=MultiByteToWideChar(CP_UTF8,0,s.data(),(int)s.size(),nullptr,0);std::wstring w((size_t)n,0);MultiByteToWideChar(CP_UTF8,0,s.data(),(int)s.size(),&w[0],n);return w;}
static std::string N(const wchar_t*w){if(!w)return"";int n=WideCharToMultiByte(CP_UTF8,0,w,-1,nullptr,0,nullptr,nullptr);std::string s((size_t)std::max(0,n),0);WideCharToMultiByte(CP_UTF8,0,w,-1,&s[0],n,nullptr,nullptr);if(!s.empty())s.pop_back();return s;}
// what WebView2 calls: a function of ours in a COM coat
template<class I,class A,class B>struct Call:I{std::atomic<ULONG> n{1};IID id;std::function<HRESULT(A,B)> f;Call(const IID&i,std::function<HRESULT(A,B)> g):id(i),f(std::move(g)){}virtual~Call(){}
 HRESULT STDMETHODCALLTYPE QueryInterface(REFIID r,void**o)override{static const IID U={0,0,0,{0xc0,0,0,0,0,0,0,0x46}};if(!o)return E_POINTER;if(IsEqualIID(r,U)||IsEqualIID(r,id)){*o=this;AddRef();return S_OK;}*o=nullptr;return E_NOINTERFACE;}
 ULONG STDMETHODCALLTYPE AddRef()override{return++n;}ULONG STDMETHODCALLTYPE Release()override{ULONG k=--n;if(!k)delete this;return k;}
 HRESULT STDMETHODCALLTYPE Invoke(A a,B b)override{return f(a,b);}};
#define ID(a,b,c,d,e,f,g,h,i,j,k) {0x##a,0x##b,0x##c,{0x##d,0x##e,0x##f,0x##g,0x##h,0x##i,0x##j,0x##k}}
struct Gui{Shared*S;Panel p;HWND box=nullptr;ICoreWebView2Environment*env=nullptr;ICoreWebView2Controller*con=nullptr;ICoreWebView2*web=nullptr;int w,h;bool co=false,told=false;std::shared_ptr<bool> here=std::make_shared<bool>(true);explicit Gui(Shared*s):S(s),p(s){}
 void size(){if(con){RECT r;GetClientRect(box,&r);con->put_Bounds(r);}}
 void start();void made(ICoreWebView2Controller*);};
static const std::wstring PAGE=W(std::string(PANEL_URL)+"drb-panel.html");
// no WebView2 on this computer: say so, and where it is
static void none(Gui*g){if(!g->told){g->told=true;InvalidateRect(g->box,nullptr,TRUE);}}
static LRESULT CALLBACK proc(HWND h,UINT m,WPARAM a,LPARAM b){auto g=(Gui*)GetWindowLongPtrW(h,GWLP_USERDATA);if(g)switch(m){
  case WM_SIZE:g->size();return 0;
  case WM_TIMER:if(g->web)g->p.tick();return 0;
  case WM_SETFOCUS:if(g->con)g->con->MoveFocus(COREWEBVIEW2_MOVE_FOCUS_REASON_PROGRAMMATIC);return 0;
  case WM_PAINT:{PAINTSTRUCT s;HDC d=BeginPaint(h,&s);RECT r;GetClientRect(h,&r);if(g->told){SetTextColor(d,RGB(240,240,240));SetBkMode(d,TRANSPARENT);r.left+=24;r.top+=24;DrawTextW(d,L"The plugin plays, but its panel needs Microsoft Edge WebView2.\nClick here to get it from Microsoft (free). Then start your music program again.",-1,&r,DT_LEFT|DT_WORDBREAK);}EndPaint(h,&s);return 0;}
  case WM_LBUTTONUP:if(g->told)ShellExecuteW(nullptr,L"open",L"https://developer.microsoft.com/microsoft-edge/webview2/",nullptr,nullptr,SW_SHOWNORMAL);return 0;}
 return DefWindowProcW(h,m,a,b);}
static const wchar_t*klass(){static std::wstring n;if(n.empty()){n=L"DrbPanel"+std::to_wstring((unsigned long long)(uintptr_t)&proc);HMODULE m=nullptr;GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS|GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,(LPCWSTR)&proc,&m);WNDCLASSW c={};c.lpfnWndProc=proc;c.hInstance=m;c.lpszClassName=n.c_str();c.hCursor=LoadCursor(nullptr,IDC_ARROW);c.hbrBackground=CreateSolidBrush(RGB(16,17,22));RegisterClassW(&c);}return n.c_str();}
void Gui::made(ICoreWebView2Controller*c){con=c;con->AddRef();if(FAILED(con->get_CoreWebView2(&web))||!web)return none(this);EventRegistrationToken t;auto ok=here;
 ICoreWebView2Controller2*c2=nullptr;static const IID IC2=ID(c979903e,d4ca,4228,92,eb,47,ee,3f,a9,6e,ab);if(SUCCEEDED(con->QueryInterface(IC2,(void**)&c2))&&c2){COREWEBVIEW2_COLOR k={255,16,17,22};c2->put_DefaultBackgroundColor(k);c2->Release();}
 ICoreWebView2Settings*s=nullptr;if(SUCCEEDED(web->get_Settings(&s))&&s){s->put_AreDefaultContextMenusEnabled(FALSE);s->put_AreDevToolsEnabled(FALSE);s->put_IsStatusBarEnabled(FALSE);s->put_IsZoomControlEnabled(FALSE);s->Release();}
 web->AddScriptToExecuteOnDocumentCreated(L"self.DRBSHELL=2;self.DRBOS='windows';(self.webkit||={}).messageHandlers={host:{postMessage:a=>(self.chrome?.webview||parent.chrome.webview).postMessage(a)}}",nullptr);
 auto msg=new Call<ICoreWebView2WebMessageReceivedEventHandler,ICoreWebView2*,ICoreWebView2WebMessageReceivedEventArgs*>(ID(57213f19,00e6,49fa,8e,07,89,8e,a0,1e,cb,d2),[this,ok](ICoreWebView2*,ICoreWebView2WebMessageReceivedEventArgs*a){LPWSTR j=nullptr;if(*ok&&SUCCEEDED(a->get_WebMessageAsJson(&j))&&j){auto u=N(j);CoTaskMemFree(j);p.message(u,true);}return S_OK;});web->add_WebMessageReceived(msg,&t);msg->Release();
 // the page has the address of the Library, so that the microphone and the links work as there. Its text comes from the plugin
 web->AddWebResourceRequestedFilter(PAGE.c_str(),COREWEBVIEW2_WEB_RESOURCE_CONTEXT_ALL);
 auto res=new Call<ICoreWebView2WebResourceRequestedEventHandler,ICoreWebView2*,ICoreWebView2WebResourceRequestedEventArgs*>(ID(ab00b74c,15f1,4646,80,e8,e7,63,41,d2,5d,71),[this,ok](ICoreWebView2*,ICoreWebView2WebResourceRequestedEventArgs*a){if(!*ok)return S_OK;auto t=p.html();if(IStream*m=SHCreateMemStream((const BYTE*)t.data(),(UINT)t.size())){ICoreWebView2WebResourceResponse*r=nullptr;if(SUCCEEDED(env->CreateWebResourceResponse(m,200,L"OK",L"Content-Type: text/html; charset=utf-8",&r))&&r){a->put_Response(r);r->Release();}m->Release();}return S_OK;});web->add_WebResourceRequested(res,&t);res->Release();
 auto per=new Call<ICoreWebView2PermissionRequestedEventHandler,ICoreWebView2*,ICoreWebView2PermissionRequestedEventArgs*>(ID(15e1c6a3,c72a,4df3,91,d7,d0,97,fb,ec,6b,fd),[](ICoreWebView2*,ICoreWebView2PermissionRequestedEventArgs*a){COREWEBVIEW2_PERMISSION_KIND k;if(SUCCEEDED(a->get_PermissionKind(&k)))a->put_State(k==COREWEBVIEW2_PERMISSION_KIND_MICROPHONE?COREWEBVIEW2_PERMISSION_STATE_ALLOW:COREWEBVIEW2_PERMISSION_STATE_DENY);return S_OK;});web->add_PermissionRequested(per,&t);per->Release();
 auto nw=new Call<ICoreWebView2NewWindowRequestedEventHandler,ICoreWebView2*,ICoreWebView2NewWindowRequestedEventArgs*>(ID(d4c185fe,c81c,4989,97,af,2d,3f,a7,ab,56,51),[](ICoreWebView2*,ICoreWebView2NewWindowRequestedEventArgs*a){a->put_Handled(TRUE);return S_OK;});web->add_NewWindowRequested(nw,&t);nw->Release();
 size();con->put_IsVisible(TRUE);web->Navigate(PAGE.c_str());
 if(const char*j=getenv("DRB_JS")){std::string js=j;auto f=[this,ok,js]{auto r=new Call<ICoreWebView2ExecuteScriptCompletedHandler,HRESULT,LPCWSTR>(ID(49511172,cc67,4bca,99,23,13,71,12,f4,c4,cc),[](HRESULT,LPCWSTR a){auto o=getenv("DRB_OUT");if(FILE*f=fopen(o?o:"drb-js.txt","a")){fprintf(f,"DRB_JS %s\n",N(a).c_str());fclose(f);}return S_OK;});web->ExecuteScript(W(js).c_str(),r);r->Release();};static std::function<void()> once;once=f;SetTimer(nullptr,0,6000,[](HWND,UINT,UINT_PTR i,DWORD){KillTimer(nullptr,i);if(once)once();once=nullptr;});}}
void Gui::start(){std::wstring dir;if(const wchar_t*l=_wgetenv(L"LOCALAPPDATA"))dir=std::wstring(l)+L"\\DrB Csound\\WebView2";CreateDirectoryW(dir.substr(0,dir.find_last_of(L'\\')).c_str(),nullptr);auto ok=here;
 auto e=new Call<ICoreWebView2CreateCoreWebView2EnvironmentCompletedHandler,HRESULT,ICoreWebView2Environment*>(ID(4e8a3389,c9d8,4bd2,b6,b5,12,4f,ee,6c,c1,4d),[this,ok](HRESULT r,ICoreWebView2Environment*v){if(!*ok)return S_OK;if(FAILED(r)||!v){none(this);return S_OK;}env=v;env->AddRef();
  auto k=new Call<ICoreWebView2CreateCoreWebView2ControllerCompletedHandler,HRESULT,ICoreWebView2Controller*>(ID(6c4819f3,c9b7,4260,81,27,c9,f5,bd,e7,f6,8c),[this,ok](HRESULT r,ICoreWebView2Controller*c){if(!*ok){if(c)c->Close();return S_OK;}if(FAILED(r)||!c)none(this);else made(c);return S_OK;});env->CreateCoreWebView2Controller(box,k);k->Release();return S_OK;});
 webview::detail::mswebview2::loader L;if(FAILED(L.create_environment_with_options(nullptr,dir.empty()?nullptr:dir.c_str(),nullptr,e)))none(this);e->Release();}
void*guiCreate(Shared*S,int w,int h){auto g=new Gui(S);g->w=w;g->h=h;g->p.eval=[g](const std::string&j){if(g->web)g->web->ExecuteScript(W(j).c_str(),nullptr);};g->p.open=[](const std::string&u){ShellExecuteW(nullptr,L"open",W(u).c_str(),nullptr,nullptr,SW_SHOWNORMAL);};return g;}
void guiMain(void*){}
void guiParent(void*x,void*v){auto g=(Gui*)x;if(g->box){SetParent(g->box,(HWND)v);return;}g->co=SUCCEEDED(CoInitializeEx(nullptr,COINIT_APARTMENTTHREADED));g->box=CreateWindowExW(0,klass(),L"",WS_CHILD|WS_VISIBLE|WS_CLIPCHILDREN,0,0,g->w,g->h,(HWND)v,nullptr,nullptr,nullptr);if(!g->box)return;SetWindowLongPtrW(g->box,GWLP_USERDATA,(LONG_PTR)g);SetTimer(g->box,1,33,nullptr);g->start();}
void guiSize(void*x,int w,int h){auto g=(Gui*)x;g->w=w;g->h=h;if(g->box)MoveWindow(g->box,0,0,w,h,TRUE);}
void guiShow(void*x,bool b){auto g=(Gui*)x;if(g->box)ShowWindow(g->box,b?SW_SHOW:SW_HIDE);if(g->con)g->con->put_IsVisible(b);}
void guiDestroy(void*x){auto g=(Gui*)x;*g->here=false;if(g->box){KillTimer(g->box,1);SetWindowLongPtrW(g->box,GWLP_USERDATA,0);}if(g->con)g->con->Close();if(g->web)g->web->Release();if(g->con)g->con->Release();if(g->env)g->env->Release();if(g->box)DestroyWindow(g->box);if(g->p.dirty||g->S->ownNew)g->p.keepOwn();if(g->co)CoUninitialize();delete g;}
