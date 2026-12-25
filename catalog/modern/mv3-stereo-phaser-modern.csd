<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-stereo-phaser-modern.csd: Stereo Phaser
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Esempio Cap.12.9_phaser

opcode Stereo_phaser(sig:a, rate:k, depth:k, stages:i):(a, a)

  PhQ:k = 2         // (range = .25 to 4 )
  // krate = p4
  klfo:k = poscil:k(0.3, rate, 1)
  mod:k = depth * klfo // (range = 200 to 8000)
  // istages = 2 ;( range = 1  to  16 iorder)
  PhSep:k = 0.1     // (range = .25 a 4 )
  PhFdbk:k = -0.99  // (-.99 a .95)

  phs1:a = phaser2(sig, mod, PhQ, stages, 2, 1, 0.5)
  phs2:a = phaser2(sig, mod, PhQ, stages, 2, 1, 0.5)

  out1:a = (phs1) * 0.5
  out2:a = (phs2) * 0.5

  xout out1, out2

endop

instr 1

  sig:a = diskin2:a("guitar.wav", 1, 0, 1)

  rate:k = p4       // velocitâ¡ Lfo
  depth:k = p5      // modulazione
  stages:i = 10     // numero di filtri allpass in serie

  a1:a, a2:a Stereo_phaser sig, rate, depth, stages

  outs (a1 + sig * 0.4) * 0.7, (a2 + sig * 0.4) * 0.7

endin
</CsInstruments>
<CsScore>
i 1 0 4 .1 100
s
i 1 0 4 .5 2000
s
</CsScore>
</CsoundSynthesizer>
