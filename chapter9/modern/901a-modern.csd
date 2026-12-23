<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 901a-modern.csd: Chowning's Drums
// Brian Evans. From The Csound Book, chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 901                                    // Chowning FM
  amp:i = ampdbfs(p4 - 96)                     // 96 dB is full scale
  carrier:i = p5
  modulator:i = p6
  lowIndex:i = p7
  highIndex:i = p8

  // all times are fractions of the note
  env:a = linseg(p9, p14 * p3, p10, p15 * p3, p11, p16 * p3, p12, p17 * p3, p13)
  bright:a = linseg(p18, p23 * p3, p19, p24 * p3, p20, p25 * p3, p21, p26 * p3, p22)
  index:a = lowIndex + (highIndex - lowIndex) * bright

  mod:a = oscili(index * modulator, modulator, Sine)
  outall(oscili(amp * env, carrier + mod, Sine))
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  dB  car  mod  I1  I2  a1   a2  a3  a4   a5  t1    t2    t3   t4  i1  i2  i3  i4  i5  t1    t2   t3   t4
i 901  0     .2   88  80   55   0   25  .75  .8  1   .15  0   .125  .125  .25  .5  1   0   0   0   0   .125  .25  .25  .25
i 901  .2    .2   88  411  377  0   25  .75  .8  1   .15  0   .125  .125  .25  .5  1   0   0   0   0   .125  .25  .25  .25
i 901  .4    .2   88  200  161  0   25  .75  .8  1   .15  0   .125  .125  .25  .5  1   0   0   0   0   .125  .25  .25  .25
</CsScore>
</CsoundSynthesizer>
