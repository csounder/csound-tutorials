<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
// 304-modern.csd: Two Notes That Add Up to Too Much
// John ffitch. From The Csound Book, chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 306
  sig:a = oscil(p4, 440, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp
i 306  0     6    .6
i 306  0     6    .6
</CsScore>
</CsoundSynthesizer>
