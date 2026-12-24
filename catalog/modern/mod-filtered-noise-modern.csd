<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-filtered-noise-modern.csd: Opcode Etude: Filtered Noise
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 1, 513, .001)
Tab3@global:i = ftgen(3, 0, 513, 5, 1, 513, .01)

// ;; Boulanger - filtered noise study (2021)
// ;; based on an instrument from 'Deepest Red' by John ffitch

gaL@global:a init 0
gaR@global:a init 0

alwayson "verb"
instr 1999  // the end
  event_i "e", 0, 45
endin

instr 1
  Dur:i = p3
  Amp:i = ampdbfs(p4)
  Rvb:i = p11
  Atk:i = p12
  Rel:i = p13

  Frq:k = line:k(p5, Dur, p6)
  Band:k = line:k(p7, Dur, p8)
  kPan:k = line:k(p9, Dur, p10)
  Fade:k = line:k(1, Dur, ampdbfs(p14))
  Env:k = adsr:k(Atk, 0.1, 1, Rel)

  aNoise:a = rand:a(Amp)
  Filt:a = butbp(aNoise, Frq, Band)
  Sig:a = Filt * Env * Fade
  aL:a, aR:a pan2 Sig, kPan
  outs aL * 8.8, aR * 8.8

  gaL += aL * Rvb
  gaR += aR * Rvb
endin

instr verb
  denorm gaL, gaR
  aL:a, aR:a reverbsc gaL, gaR, 0.95, sr / 2
  outs aL * 8.8, aR * 8.8
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
//1 strt   dur amp cfSt cfNd bwSt bwNd PnSt PnNd rev Atk   Rel   Fade
i 1 000.00 60  -20 0354 0144 100  040  0.15 0.9  .62 02.00 03.00 -22

i 1 011.00 49 -20 0054 0544 040 140 0.85 0.09 .52 03.00 03.00 -22

i 1 026.00 34 -22 0374 0134 100 240 0.45 0.19 .72 03.00 03.00 -23

i 1 033.00 27 -19 0074 0474 200 050 0.25 0.01 .60 02.00 06.00 -23

i 1 041.00 19 -13 0304 0059 190 080 0.45 0.31 .52 02.00 04.00 +01
i 1 045.00 15 -14 0294 0068 180 070 0.95 0.01 .42 02.00 04.00 +02
i 1 048.00 12 -15 0334 0049 150 060 0.05 0.91 .32 02.00 04.00 +03

i 1 050.00 19.00 -22 2354 2044 060 140 0.15 0.99 .82 02.00 03.00 -18
i 1 050.02 17.01 -24 1834 2194 050 100 0.95 0.09 .72 02.00 03.00 -22

i 1 058.00 2 -18 0254 0184 100 040 0.15 0.99 .62 06.00 03.00 -22

i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
