<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-trmix-modern.csd: Mix Partials
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1

  ain:a = diskin2:a("fox.wav", 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1         // ifd analysis
  fst:f = partials(fs1, fsi2, 0.003, 1, 3, 500)  // partial tracking
  fslo:f, fshi:f trsplit fst, 1000               // split partial tracks at 1000 Hz
  fscl:f = trscale(fshi, 1.3)                    // shift the upper tracks
  fmix:f = trmix(fslo, fscl)                     // mix the shifted and unshifted tracks
  aout:a = tradsyn(fmix, 1, 1, 500, 1)           // resynthesis of tracks
  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
