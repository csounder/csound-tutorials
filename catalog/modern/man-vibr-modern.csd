<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vibr-modern.csd: Vibr
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave

instr 1

  averageamp:k init 500
  averagefreq:k init 4
  vib:k = vibr(averageamp, averagefreq, 1)
  sig:a = poscil:a(0.8, 220 + vib, 1)  // add vibrato
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
