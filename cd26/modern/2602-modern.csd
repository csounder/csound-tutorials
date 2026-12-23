<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2602-modern.csd: Ring Modulation
// Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // SINE

instr 1  // ring modulation
  env:k = linen:k(p4, 0.1, p3, 0.05)
  mod:a = oscili:a(env, p5, 1)
  car:a = oscili:a(mod, p6, 1)
  outall car
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  am     fm     fc
i 1    0     1.9  0.305  32.7   392
i 1    2     1.9  0.305  82.4   392
i 1    4     1.9  0.305  97.9   392
i 1    6     1.9  0.305  277.1  392
i 1    8     2    0.305  24.5   392
</CsScore>
</CsoundSynthesizer>
