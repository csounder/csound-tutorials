<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-four-adsr-modern.csd: Four Envelopes Side by Side
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel - 2021

// both amplitude and filter use same ADSR curves
instr 1
  env:k = adsr:k(0.01, 0.5, 0.5, p4)        // linear envelope
  sig:a = vco2(env, 110)                    // A+D+S+R = p3
  sig = rezzy(sig, 500 + (env * 1000), 10)  // same curve but scaled
  outs sig, sig
endin

instr 2                                     // midi behavior
  env:k = madsr:k(0.01, 0.5, 0.5, p4)       // linear envelope
  sig:a = vco2(env, 110)                    // A+D+S = p3, then go into Release stage
  sig = rezzy(sig, 500 + (env * 1000), 10)  // same curve but scaled
  outs sig, sig
endin

instr 3
  env:k = xadsr:k(0.01, 0.5, 0.5, p4)       // exponential envelope
  sig:a = vco2(env, 110)                    // A+D+S+R = p3
  sig = rezzy(sig, 500 + (env * 1000), 10)  // same curve but scaled
  outs sig, sig
endin

instr 4                                     // midi behavior
  env:k = mxadsr:k(0.01, 0.5, 0.5, p4)      // exponential envelope
  sig:a = vco2(env, 110)                    // A+D+S = p3, then go into Release stage
  sig = rezzy(sig, 500 + (env * 1000), 10)  // same curve but scaled
  outs sig, sig
endin
</CsInstruments>
<CsScore>
s
i 1 1 2 .01  // same notes for everyone!
i 1 5 . .5
i 1 9 . 1.5
s
i 2 1 2 .01
i 2 5 . .5
i 2 9 . 1.5
s
i 3 1 2 .01
i 3 5 . .5
i 3 9 . 1.5
s
i 4 1 2 .01
i 4 5 . .5
e
</CsScore>
</CsoundSynthesizer>
