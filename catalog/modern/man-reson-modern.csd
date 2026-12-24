<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-reson-modern.csd: Reson
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  saw:a = vco2(0.2, 220)         // sawtooth
  kcf:k = line:k(220, p3, 1760)  // vary cut-off frequency from 220 to 1280 Hz
  kbw:k = p4                     // vary bandwidth of filter too
  res:a = reson(saw, kcf, kbw)
  sig:a = balance(res, saw)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 4 10  // bandwidth of filter = 10 Hz
i 1 + 4 50  // 50 Hz and
i 1 + 4 200  // 200 Hz
e
</CsScore>
</CsoundSynthesizer>
