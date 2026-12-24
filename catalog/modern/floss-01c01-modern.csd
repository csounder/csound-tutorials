<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01c01-modern.csd: Loudness on a Line, Loudness in Decibels
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by joachim heintz

instr 1                       // linear amplitude rise
  amp:k = line:k(0, p3, 1)    // amp rise 0->1
  sig:a = oscils(1, 1000, 0)  // 1000 Hz sine
  aout:a = sig * amp
  outs aout * 0.85, aout * 0.85
endin

instr 2                       // linear rise of dB
  kdb:k = line:k(-80, p3, 0)  // dB rise -60 -> 0
  sig:a = oscils(1, 1000, 0)  // 1000 Hz sine
  amp:k = ampdb(kdb)          // transformation db -> amp
  aout:a = sig * amp
  outs aout * 0.85, aout * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0  10
i 2 11 10
</CsScore>
</CsoundSynthesizer>
