<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g09-wgbow-modern.csd: A Cloud of Bowed Strings
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gsine@global:i = ftgen(0, 0, 4096, 10, 1)

gSendL@global:a, gSendR@global:a init 0

instr 1  // wgbow instrument
  amp:k = 0.3
  freq:k = p4
  pres1:i = p5
  pres2:i = p6
  // kpres (bow pressure) defined using a random spline
  pres:k = rspline:k(p5, p6, 0.5, 2)
  rat:k = 0.127236
  vibf:k = 4.5
  vibamp:k = 0
  minfreq:i = 20
  // call the wgbow opcode
  SigL:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gsine, minfreq)
  // modulating delay time
  del:k = rspline:k(0.01, 0.1, 0.1, 0.5)
  // bow pressure parameter delayed by a varying time in the right channel
  pres = vdel_k(pres, del, 0.2, 2)
  SigR:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gsine, minfreq)
  outs SigL * 2.2, SigR * 2.2
  // send some audio to the reverb
  gSendL = gSendL + SigL / 3
  gSendR = gSendR + SigR / 3
endin

instr 2  // reverb
  RvbL:a, RvbR:a reverbsc gSendL, gSendR, 0.9, 7000
  outs RvbL * 2.2, RvbR * 2.2
  clear gSendL, gSendR
endin
</CsInstruments>
<CsScore>
// instr. 1
// p4 = pitch (hz.)
// p5 = minimum bow pressure
// p6 = maximum bow pressure
// 7 notes played by the wgbow instrument
i 1 0 40 70  0.03 0.1
i 1 0 40 85  0.03 0.1
i 1 0 40 100 0.03 0.09
i 1 0 40 135 0.03 0.09
i 1 0 40 170 0.02 0.09
i 1 0 40 202 0.04 0.1
i 1 0 40 233 0.05 0.11
// reverb instrument
i 2 0 40
</CsScore>
</CsoundSynthesizer>
