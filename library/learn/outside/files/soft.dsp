// soft.dsp: the same filter in Faust. Try it on https://faustide.grame.fr
// Or make an opcode for Csound on your own computer, in two steps (Linux; on a Mac take the options from soft.cpp):
//   faust -uim -a csound.cpp soft.dsp -o soft-faust.cpp
//   c++ -O2 -shared -fPIC -DOPCODE_NAME=fsoft -DUSE_DOUBLE -I/usr/include/csound soft-faust.cpp -o libfsoft.so
// Then, in Csound:   asig  fsoft  .05
import("stdfaust.lib");
amount = hslider("amount", .05, 0, 1, .001);
soft(a) = *(a) : + ~ *(1 - a);
process = 2 * os.lf_sawpos(220) - 1 : soft(amount) * .5;
