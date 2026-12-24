<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-autorun-modern.csd: Fractal Loop
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, -10, 1, 0.5, 0.1, 0.2, 0.3)

// autorun.orc

gwave@global:i = 1

instr 1                     // example event generating instrument: a simple fractal loop
  // ihold                                                  ; RUN FOREVER
  kx1:k init 0
  kx2:k init 0
  dur:i = 1.5
  speed:i = 6
  time:k = phasor:k(speed)  // timer for
  trig:k = trigger(time, 0.5, 0) // event generation
  if (trig < 0.5) goto noevent
  kx1 = kx1 * kx1 - 1.74    // some simple fractal
  kx2 = kx2 * kx2 - 1.7499  // parameter generation
  amp:k = 0.05 + (kx2 + 2) / 4 * 0.9
  cps:k = 200 + 100 * kx1 / 2
  igoto noevent             // don't schedule
initsched:                  // at first init
  schedule 2, 0, dur, i(amp), i(cps)
  reinit initsched          // reinit schedule
  // for each event
noevent:
endin

instr 2                     // sound generating instrument

  env:k = expon:k(1, 1, 0.01)
  amp:k = 0.61 * p4 * env
  sig:a = oscili:a(amp, p5, gwave)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// AUTORUN.SCO

// f 0 30 ; RUN FOR ... SECONDS
i 1 0 30  // START REALTIME COMPOSING INSTRUMENT
e
</CsScore>
</CsoundSynthesizer>
