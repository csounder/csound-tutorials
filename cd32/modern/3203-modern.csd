<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3203-modern.csd: The Cymbal as a Waveform
// Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Cymbal@global:i = ftgen(1, 0, 131072, 1, "cym.flac", 0, 0, 1)  // ONE OF THE TWO CYMBALS

instr 1
  // read the table with the sample p4 times per second
  a1:a = oscili:a(p5, p4, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq   amp
i 1    0     2    .5     .4
i 1    .5    2    .7     .4
i 1    .9    2    .3     .4
i 1    1     2    .9     .4
i 1    1.1   6    .2435  .4
i 1    1.15  8    .2477  .4
</CsScore>
</CsoundSynthesizer>
