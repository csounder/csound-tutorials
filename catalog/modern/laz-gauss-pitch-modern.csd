<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-gauss-pitch-modern.csd: Out of Tune, by the Bell Curve
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Normal distribution of error pitch

instr 1
  err:k = gauss:k(10)
  aout:a = oscili:a(0.6, 440 + err)
  outall aout
endin

instr 2
  err1:k = gauss:k(10)
  err2:k = gauss:k(10)
  a0:a = oscili:a(0.3, 440)
  a1:a = oscili:a(0.3, 440 + err1)
  a2:a = oscili:a(0.3, 440 + err2)
  outall a0 + a1 + a2
endin
</CsInstruments>
<CsScore>
i 1 0 4
i 2 4 8
e
</CsScore>
</CsoundSynthesizer>
