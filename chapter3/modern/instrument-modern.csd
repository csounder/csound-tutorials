<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// instrument-modern.csd: A Missing Instrument
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 1
  env:k = linen(p4, 0.01, p3, 0.3)
  sig:a = oscili(env, cpspch(p5), Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  pch
i 1    0     1    .3   8.00
//ins  strt  dur  amp  pch
i 2    1     1    .3   8.04
//ins  strt  dur  amp  pch
i 1    2     1    .3   8.07
</CsScore>
</CsoundSynthesizer>
