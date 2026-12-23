<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1201-modern.csd: Simple FM, after Chowning
// Russell Pinkston. From The Csound Book, chapter 12. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 2048, 10, 1)  // sine

instr 1201                                   // simple Chowning FM
  amp:i = p4
  carrier:i = p5
  modulator:i = p6
  indexMax:i = p7
  indexMin:i = p8
  attack:i = p9
  decay:i = p10

  env:k = expseg(0.001, attack, 1, p3 - attack - decay, 1, decay, 0.001)
  index:k = indexMin + (indexMax - indexMin) * env
  mod:a = oscili(index * modulator, modulator, Sine)      // deviation = index * modulator
  outall(oscili(amp * env, carrier + mod, Sine))
endin
</CsInstruments>
<CsScore>
// BRASS
//ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  0     .6   0.6  440    440    5    0     .1    .2

// WOODWIND
//ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  1     .6   0.6  900    300    2    0     .1    .2

// BASSOON
//ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  2     .6   0.6  500    100    1.5  0     .1    .2

// CLARINET
//ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  3     .6   0.6  900    600    4    2     .1    .2

// BELL
//ins   strt  dur  amp  carhz  modhz  ndx  ndx1  rise  decay
i 1201  4     15   0.6  200    280    10   0     .001  14.99
</CsScore>
</CsoundSynthesizer>
