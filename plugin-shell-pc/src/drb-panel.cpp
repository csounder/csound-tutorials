// The window on Linux: a small program of its own that shows the panel with WebKitGTK inside the window of the host.
// It talks with the plugin through one socket (file descriptor 3): a letter, a length, the text. If it ends, the plugin plays on.
#include <gtk/gtk.h>
#include <gdk/gdkx.h>
#include <X11/Xlib.h>
#include <webkit2/webkit2.h>
#include <jsc/jsc.h>
#include <sys/socket.h>
#include <unistd.h>
#include <cstring>
#include <string>
static GtkWidget*win;static WebKitWebView*web;static std::string in;
static void put(char k,const std::string&t){std::string m(1,k);uint32_t n=(uint32_t)t.size();m.append((char*)&n,4);m+=t;size_t i=0;while(i<m.size()){auto r=send(3,m.data()+i,m.size()-i,MSG_NOSIGNAL);if(r<=0){gtk_main_quit();return;}i+=(size_t)r;}}
static void got(WebKitUserContentManager*,WebKitJavascriptResult*r,gpointer){char*j=jsc_value_to_json(webkit_javascript_result_get_js_value(r),0);if(j){put('M',j);g_free(j);}}
static void answer(GObject*o,GAsyncResult*r,gpointer){GError*e=nullptr;JSCValue*v=webkit_web_view_evaluate_javascript_finish(WEBKIT_WEB_VIEW(o),r,&e);char*s=v?jsc_value_to_string(v):nullptr;put('A',s?s:e?e->message:"nothing");g_free(s);if(v)g_object_unref(v);if(e)g_error_free(e);}
static void picture(GObject*o,GAsyncResult*r,gpointer d){auto s=webkit_web_view_get_snapshot_finish(WEBKIT_WEB_VIEW(o),r,nullptr);if(s){cairo_surface_write_to_png(s,(char*)d);cairo_surface_destroy(s);}put('A',s?"picture":"no picture");g_free(d);}
static void act(char k,const std::string&t){
 if(k=='J')webkit_web_view_evaluate_javascript(web,t.data(),(gssize)t.size(),nullptr,nullptr,nullptr,nullptr,nullptr);
 else if(k=='H')webkit_web_view_load_html(web,t.c_str(),"https://csound-tutorials.netlify.app/catalog/studio/");
 else if(k=='S'){int w=0,h=0;if(sscanf(t.c_str(),"%d %d",&w,&h)==2&&w>0&&h>0){gtk_window_resize(GTK_WINDOW(win),w,h);gdk_window_move_resize(gtk_widget_get_window(win),0,0,w,h);}}
 else if(k=='V'){if(t=="1")gtk_widget_show_all(win);else gtk_widget_hide(win);}
 else if(k=='Q')webkit_web_view_evaluate_javascript(web,t.data(),(gssize)t.size(),nullptr,nullptr,nullptr,answer,nullptr); // for tests: a question
 else if(k=='P')webkit_web_view_get_snapshot(web,WEBKIT_SNAPSHOT_REGION_VISIBLE,WEBKIT_SNAPSHOT_OPTIONS_NONE,nullptr,picture,g_strdup(t.c_str()));}
static gboolean comes(GIOChannel*,GIOCondition c,gpointer){char b[65536];auto n=recv(3,b,sizeof b,MSG_DONTWAIT);if(n==0||(n<0&&errno!=EAGAIN&&errno!=EINTR)||(c&G_IO_HUP)){gtk_main_quit();return FALSE;}if(n>0)in.append(b,(size_t)n);
 size_t i=0;while(in.size()-i>=5){uint32_t l;memcpy(&l,in.data()+i+1,4);if(in.size()-i-5<l)break;act(in[i],in.substr(i+5,l));i+=5+l;}in.erase(0,i);return TRUE;}
static gboolean may(WebKitWebView*,WebKitPermissionRequest*r,gpointer){if(WEBKIT_IS_USER_MEDIA_PERMISSION_REQUEST(r)&&!webkit_user_media_permission_is_for_video_device(WEBKIT_USER_MEDIA_PERMISSION_REQUEST(r)))webkit_permission_request_allow(r);else webkit_permission_request_deny(r);return TRUE;}
// nothing leaves the panel: it is one page. (A link comes to the plugin as a message, and the browser opens it)
static gboolean goes(WebKitWebView*,WebKitPolicyDecision*d,WebKitPolicyDecisionType t,gpointer){if(t==WEBKIT_POLICY_DECISION_TYPE_NEW_WINDOW_ACTION){webkit_policy_decision_ignore(d);return TRUE;}return FALSE;}
// "Open a sound", "Open a picture": a window of its own, because ours is a child of the host's
static void chosen(GtkDialog*d,int r,gpointer q){auto rq=WEBKIT_FILE_CHOOSER_REQUEST(q);char*f=r==GTK_RESPONSE_ACCEPT?gtk_file_chooser_get_filename(GTK_FILE_CHOOSER(d)):nullptr;if(f){const char*l[]={f,nullptr};webkit_file_chooser_request_select_files(rq,l);g_free(f);}else webkit_file_chooser_request_cancel(rq);g_object_unref(rq);gtk_widget_destroy(GTK_WIDGET(d));}
static gboolean file(WebKitWebView*,WebKitFileChooserRequest*q,gpointer){auto d=gtk_file_chooser_dialog_new("Open",nullptr,GTK_FILE_CHOOSER_ACTION_OPEN,"Cancel",GTK_RESPONSE_CANCEL,"Open",GTK_RESPONSE_ACCEPT,nullptr);if(auto f=webkit_file_chooser_request_get_mime_types_filter(q))gtk_file_chooser_set_filter(GTK_FILE_CHOOSER(d),f);g_signal_connect(d,"response",G_CALLBACK(chosen),g_object_ref(q));gtk_window_set_keep_above(GTK_WINDOW(d),TRUE);gtk_widget_show_all(d);gtk_window_present(GTK_WINDOW(d));return TRUE;}
// the window of a host does not give us the keyboard by itself
static gboolean press(GtkWidget*,GdkEventButton*,gpointer){auto w=gtk_widget_get_window(win);auto d=GDK_WINDOW_XDISPLAY(w);gdk_x11_display_error_trap_push(gdk_window_get_display(w));XSetInputFocus(d,GDK_WINDOW_XID(w),RevertToParent,CurrentTime);gdk_x11_display_error_trap_pop_ignored(gdk_window_get_display(w));GdkEvent*e=gdk_event_new(GDK_FOCUS_CHANGE);e->focus_change.window=(GdkWindow*)g_object_ref(w);e->focus_change.in=TRUE;gtk_widget_send_focus_change(GTK_WIDGET(web),e);gdk_event_free(e);gtk_widget_grab_focus(GTK_WIDGET(web));return FALSE;}
int main(int c,char**v){setenv("GDK_BACKEND","x11",1);setenv("WEBKIT_DISABLE_DMABUF_RENDERER","1",0);
 if(c<4||!gtk_init_check(&c,&v))return 2;unsigned long parent=strtoul(v[1],nullptr,10);int w=atoi(v[2]),h=atoi(v[3]);
 win=gtk_window_new(parent?GTK_WINDOW_POPUP:GTK_WINDOW_TOPLEVEL);gtk_window_set_default_size(GTK_WINDOW(win),w,h);
 auto m=webkit_user_content_manager_new();g_signal_connect(m,"script-message-received::host",G_CALLBACK(got),nullptr);webkit_user_content_manager_register_script_message_handler(m,"host");
 auto us=webkit_user_script_new("self.DRBSHELL=2;self.DRBOS='linux'",WEBKIT_USER_CONTENT_INJECT_ALL_FRAMES,WEBKIT_USER_SCRIPT_INJECT_AT_DOCUMENT_START,nullptr,nullptr);webkit_user_content_manager_add_script(m,us);webkit_user_script_unref(us);
 auto ss=webkit_user_style_sheet_new("select{-webkit-appearance:none!important;appearance:none!important}",WEBKIT_USER_CONTENT_INJECT_ALL_FRAMES,WEBKIT_USER_STYLE_LEVEL_USER,nullptr,nullptr);webkit_user_content_manager_add_style_sheet(m,ss);webkit_user_style_sheet_unref(ss);
 auto cx=webkit_web_context_new_ephemeral();web=WEBKIT_WEB_VIEW(g_object_new(WEBKIT_TYPE_WEB_VIEW,"user-content-manager",m,"web-context",cx,nullptr));
 auto s=webkit_web_view_get_settings(web);g_object_set(s,"enable-media-stream",TRUE,"enable-webaudio",TRUE,"enable-developer-extras",FALSE,"hardware-acceleration-policy",WEBKIT_HARDWARE_ACCELERATION_POLICY_NEVER,nullptr);
 GdkRGBA bg={.063,.067,.086,1};webkit_web_view_set_background_color(web,&bg);
 g_signal_connect(web,"permission-request",G_CALLBACK(may),nullptr);g_signal_connect(web,"run-file-chooser",G_CALLBACK(file),nullptr);g_signal_connect(web,"decide-policy",G_CALLBACK(goes),nullptr);g_signal_connect(web,"button-press-event",G_CALLBACK(press),nullptr);
 g_signal_connect(win,"destroy",G_CALLBACK(gtk_main_quit),nullptr);gtk_container_add(GTK_CONTAINER(win),GTK_WIDGET(web));
 // our window becomes a child of the window that the host has given to us
 if(parent){gtk_widget_realize(win);auto x=gtk_widget_get_window(win);auto d=GDK_WINDOW_XDISPLAY(x);gdk_x11_display_error_trap_push(gdk_window_get_display(x));XReparentWindow(d,GDK_WINDOW_XID(x),(Window)parent,0,0);XSync(d,False);if(gdk_x11_display_error_trap_pop(gdk_window_get_display(x)))return 3;}
 gtk_widget_show_all(win);if(parent)gdk_window_move_resize(gtk_widget_get_window(win),0,0,w,h);
 auto ch=g_io_channel_unix_new(3);g_io_channel_set_encoding(ch,nullptr,nullptr);g_io_channel_set_buffered(ch,FALSE);g_io_add_watch(ch,(GIOCondition)(G_IO_IN|G_IO_HUP),comes,nullptr);
 put('W',std::to_string((unsigned long)GDK_WINDOW_XID(gtk_widget_get_window(win))));gtk_main();return 0;}
