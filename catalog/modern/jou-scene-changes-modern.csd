<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-scene-changes-modern.csd: Chords that Change by Themselves
// Joachim Heintz. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr set_transp
  // receive the live audio input
  LvIn:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  // create software busses
  chn_k "transp1", 3
  chn_k "transp2", 3
  chn_k "transp3", 3
  chn_k "transp4", 3
  // set initial values
  chnset -449, "transp1"
  chnset -315, "transp2"
  chnset 71, "transp3"
  chnset 688, "transp4"
  // receive the values from the software busses
  Cent1:k = chnget:k("transp1")
  Cent2:k = chnget:k("transp2")
  Cent3:k = chnget:k("transp3")
  Cent4:k = chnget:k("transp4")
  // perform fourier transform
  fLvIn:f = pvsanal(LvIn, 1024, 256, 1024, 1)
  // perform four voice transposition
  fTp1:f = pvscale(fLvIn, cent(Cent1))
  fTp2:f = pvscale(fLvIn, cent(Cent2))
  fTp3:f = pvscale(fLvIn, cent(Cent3))
  fTp4:f = pvscale(fLvIn, cent(Cent4))
  // resynthesize
  Tp1:a = pvsynth(fTp1)
  Tp2:a = pvsynth(fTp2)
  Tp3:a = pvsynth(fTp3)
  Tp4:a = pvsynth(fTp4)
  // panning
  aL1:a, aR1:a pan2 Tp1, 0.1
  aL2:a, aR2:a pan2 Tp2, 0.33
  aL3:a, aR3:a pan2 Tp3, 0.67
  aL4:a, aR4:a pan2 Tp4, 0.9
  aL:a = (aL1 + aL2 + aL3 + aL4) / 3
  aR:a = (aR1 + aR2 + aR3 + aR4) / 3
  // add and apply envelope
  Hul:k = linsegr:k(0, 0.3, 1, p3 - 0.3, 1, 0.5, 0)
  aL = aL * Hul
  aR = aR * Hul
  outs aL * 2.3, aR * 2.3
endin

instr change_transp
  chnset -568, "transp1"
  chnset -386, "transp2"
  chnset 428, "transp3"
  chnset 498, "transp4"
  turnoff
endin
</CsInstruments>
<CsScore>
i "set_transp" 0 36
// i "change_transp" 5 1
i "change_transp" 0 1
</CsScore>
</CsoundSynthesizer>
