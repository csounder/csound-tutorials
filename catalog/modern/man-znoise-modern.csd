<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-znoise-modern.csd: Noise with One Pole
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  beta:k = line:k(-0.9999, p3, 0.9999)  // change beta value between -1 to 1
  sig:a = noise(0.3, beta)
  sig = clip(sig, 2, 0.9)               // clip signal
  outs sig*0.216, sig*0.216

endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
