/* soft.cpp: an opcode of your own for Csound, in C++. It makes a sound softer.
     asig  soft  ain, kamount        kamount from 0 (nothing gets through) to 1 (everything does)

   Linux:   c++ -O2 -std=c++17 -shared -fPIC soft.cpp -o libsoft.so -I/usr/include/csound -DUSE_DOUBLE
   Mac:     c++ -O2 -std=c++17 -dynamiclib -undefined dynamic_lookup soft.cpp -o libsoft.dylib \
              -I/Library/Frameworks/CsoundLib64.framework/Headers -DUSE_DOUBLE
   Then:    csound --opcode-lib=./libsoft.so soft.csd
   From Dr.B's Csound Instrument Library. Free to use, for everything. */
#include <plugin.h>

struct Soft : csnd::Plugin<1, 2> {             // one thing comes out, two things go in
  MYFLT y;                                     // what has to be remembered from sample to sample

  int init() {                                 // once, when the note begins
    y = 0;
    return OK;
  }

  int aperf() {                                // again and again, for the next ksmps samples
    csnd::AudioSig in(this, inargs(0)), out(this, outargs(0), true);
    MYFLT amount = inargs[1];
    auto x = in.begin();
    for (MYFLT &s : out) {
      y += amount * (*x++ - y);                // <- this line is the whole opcode
      s = y;
    }
    return OK;
  }
};

#include <modload.h>
void csnd::on_load(Csound *csound) {           // tell Csound: this is its name, a comes out, a and k go in
  csnd::plugin<Soft>(csound, "soft", "a", "ak", csnd::thread::ia);
}
