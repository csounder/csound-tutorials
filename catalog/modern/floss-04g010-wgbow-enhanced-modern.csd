<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g010-wgbow-enhanced-modern.csd: Eight Bowed Strings and a Slow Hand
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gsine@global:i = ftgen(0, 0, 4096, 10, 1)

gSend@global:a init 0

instr 1  // wgbow instrument
  amp:k = 0.1
  freq:k = p4
  pres:k = 0.2
  rat:k = rspline:k(0.006, 0.988, 0.1, 0.4)
  vibf:k = 4.5
  vibamp:k = 0
  minfreq:i = 20
  Sig:a = wgbow(amp, freq, pres, rat, vibf, vibamp, gsine, minfreq)
  Sig = butlp(Sig, 2000)
  Sig = pareq(Sig, 80, 6, 0.707)
  outs (Sig * 2.6)*0.741, (Sig * 2.6)*0.741
  gSend = gSend + Sig / 3
endin

instr 2  // reverb
  RvbL:a, RvbR:a reverbsc gSend, gSend, 0.9, 7000
  outs (RvbL * 2.6)*0.741, (RvbR * 2.6)*0.741
  clear gSend
endin
</CsInstruments>
<CsScore>
// instr. 1 (wgbow instrument)
// p4 = pitch (hertz)
// wgbow instrument
i 1 0 40 20
i 1 0 40 40
i 1 0 40 80
i 1 0 40 160
i 1 0 40 320
i 1 0 40 640
i 1 0 40 1280
i 1 0 40 2460
// reverb instrument
i 2 0 40
</CsScore>
</CsoundSynthesizer>
