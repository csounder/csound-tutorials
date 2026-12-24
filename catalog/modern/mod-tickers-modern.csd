<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-tickers-modern.csd: Three Kinds of Ticker
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 513, 5, .0001, 33, 1, 480, .000001)
Tab3@global:i = ftgen(3, 0, 257, 7, .5, 128, 1, 129, .25)
Tab4@global:i = ftgen(4, 0, 257, 7, 0, 128, 1, 129, 0)

instr 1                                 // simple ticking instrument

  cps:i = cpspch(p5)                    // oscil pitch
  lfohz:i = p8                          // repeat envelope frequency
  envlp:a = linen:a(p4, p6, p3, p7)     // overall envelope
  gate:a = oscili:a(envlp, lfohz, p9)   // repeating envelope
  sig:a = oscili:a(gate, cps, p10)
  outs sig, sig

endin

instr 2                                 // ticking instrument w/ timout/reinit

  amp:i = p4
  cps:i = cpspch(p5)
  rise:i = p6
  decay:i = p7
  pkhz:i = p8
  amfn:i = p9
  sinefn:i = p10
  hzfn:i = p11
  panfn:i = p12

  lfohz:k = oscil1i(0, pkhz, p3, hzfn)  // controls varying lfo freq
  panfac:k = oscil1i(0, 1, p3, panfn)   // controls dynamic panning
  lfohz init pkhz                       // init for first tick

reinitstart:
  lfodur:i = 1 / 25                     // tick duration is fixed
  micro:k = oscil1i(0, amp, lfodur, amfn) // envelope for each tick
  timout 0, 1 / i(lfohz), resume        // varying tick rate
  reinit reinitstart

resume:
  rireturn                              // end of reinit block

  envlp:a = linen:a(micro, rise, p3, decay)
  sig:a = oscili:a(envlp, cps, sinefn)
  left:a = sig * sqrt(panfac)
  right:a = sig * sqrt(1 - panfac)
  outs left, right

endin

instr 3                                 // Version of Instr2 w/Pitch Bend

  amp:i = p4
  icps:i = cpspch(p5)
  rise:i = p6
  decay:i = p7
  pkhz:i = p8
  amfn:i = p9
  sinefn:i = p10
  hzfn:i = p11
  panfn:i = p12
  bend:i = p13
  bendfn:i = p14

  lfohz:k = oscil1i(0, pkhz, p3, hzfn)
  panfac:k = oscil1i(0, 1, p3, panfn)
  pbend:k = oscil1i(0, bend, p3, bendfn)
  lfohz init pkhz

reinitstart:
  lfodur:i = 1 / 25                     // tick duration is fixed
  micro:k = oscil1i(0, amp, lfodur, amfn) // envelope for each tick
  timout 0, 1 / i(lfohz), resume        // varying tick rate
  reinit reinitstart

resume:
  rireturn

  envlp:a = linen:a(micro, rise, p3, decay)
  kcps:k = icps + pbend * icps
  sig:a = oscili:a(envlp, kcps, sinefn)
  left:a = sig * sqrt(panfac)
  right:a = sig * sqrt(1 - panfac)
  outs left, right

endin
</CsInstruments>
<CsScore>
// the individual tick envelope function for instrs 2 & 3

// pan control functions

//parms: st dur amp  pch   rise decay lfohz lfofn oscfn
i 1      0  3   .488 13.00 1    2     15    2     1
i 1      +  .   .    .     .    .     20
i 1      +  .   .    .     .    .     25
e

s
//parms: st dur amp   pch   rise decay lfohz amfn oscfn lfohzfn panfn
i 2      0  3   16000 13.00 1    2     15    2    1     3       4
i 2      +  .   .     .     .    .     20
i 2      +  .   .     .     .    .     25

s
//parms: st dur amp   pch   rise decay lfohz amfn oscfn lfohzfn panfn ibend bendfn
i 3      0  3   16000 12.06 1    2     15    2    1     3       4     .25   4
i 3      +  .   .     .     .    .     20
i 3      +  .   .     .     .    .     25
e
</CsScore>
</CsoundSynthesizer>
