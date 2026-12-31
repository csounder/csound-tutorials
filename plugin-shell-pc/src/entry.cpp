#include "shell.h"
extern "C"{
#ifdef __GNUC__
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wattributes"
#endif
extern const CLAP_EXPORT struct clap_plugin_entry clap_entry={CLAP_VERSION_INIT,drb_init,drb_deinit,drb_factory};
}
