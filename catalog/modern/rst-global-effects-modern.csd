<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-global-effects-modern.csd: Bars into Two Global Effects
// Stefano Cucchi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsend1@global:a init 0
gsend2@global:a init 0

instr 1       // produce a sound and turn on instr 100 & 101 (effects)

  bar:a = barmodel(2, 2, p4, 0.000001, 0.0103, 20, p5, p6, p7)
  outs (bar * p8) * 2.2, (bar * p8) * 2.2
  turnon 100  // the instruments 100 & 101 are ON also when instr 1 is no longer playng
  turnon 101
  gsend1 = gsend1 + (bar * p8)
  gsend2 = gsend2 + (bar * p8)
endin

instr 2       // producing another sound

  a1:a = oscili:a(0.01, 440)
  // NO local output

  gsend1 = gsend1 + a1
  gsend2 = gsend2 + a1

endin

instr 100

  phaser:a = phaser1(gsend1, 4700, 1000, -0.8)
  outs (phaser * 0.8) * 2.2, (phaser * 0.8) * 2.2
  clear gsend1

endin

instr 101

  afold:a = fold(gsend2, 9)
  outs (afold * 0.5) * 2.2, (afold * 0.5) * 2.2
  clear gsend2

endin
</CsInstruments>
<CsScore>
i 1 0 10 1  0.132 500  0.009 0.4
i 1 7 6  14 0.02  5000 0.09  0.01
// instumennt 1 stop playing - instrument 100 & 101 are ON until the end of the score.
i 2 13 4  // (you can hear the sine wave of instrument 2 through instrument 100 & 101)

e
</CsScore>
</CsoundSynthesizer>
