<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3006-modern.csd: Noise Band, Widening
// Kim Cascone. From The Csound Book, CD-ROM chapter 30. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)  // SINE
Sine@global:i  = ftgen(11, 0, 2048, 10, 1)  // SINE

grvbsig@global:a init 0                    // to the reverb

instr 2                                    // noise band
  freq:k = p5
  ramp:k = linseg:k(0, p3 * 0.8, p4 / 3277, p3 * 0.2, 0) // this controls the amp of randi
  env1:k = linen:k(p4, 0, p3, 10)          // this controls the frq of randi
  anoise:a = randi:a(ramp, env1)
  osc:a = oscil:a(anoise, freq, 11)        // anoise is fed to the a input of aosc
  kpan:k = oscil:k(1, 0.09, 1)
  osc2:a = reson(osc, kpan + 100, 100, 2)  // kpan+100 is offset for filter sweep input
  outch 1, osc2 * kpan, 2, osc2 * (1 - kpan)
  grvbsig = grvbsig + (osc2 * 0.2)
endin

instr 99                                   // global reverb
  a1:a = reverb2(grvbsig, p4, p5)
  outch 1, a1, 2, a1
  grvbsig = 0
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp   freq
i 2    0     12   1500  1000
i 2    8     12   1000  3000
i 2    16    12   200   2600
//ins  strt  dur  time  hfdiff
i 99   0     32   6     .2
</CsScore>
</CsoundSynthesizer>
