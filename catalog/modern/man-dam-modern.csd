<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-dam-modern.csd: Dynamic Processor
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1  // normal audio

  sig:a = diskin2:a("beats.wav", 1, 0, 1)
  outs sig * 0.85, sig * 0.85

endin

instr 2  // compressed audio

  threshold:k = 0.2
  comp1:i = 0.8
  comp2:i = 0.2
  rtime:i = 0.01
  ftime:i = 0.5
  sig:a = diskin2:a("beats.wav", 1, 0, 1)
  sig = dam(sig, threshold, comp1, comp2, rtime, ftime)
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0   2
i 2 2.5 8.5

e
</CsScore>
</CsoundSynthesizer>
