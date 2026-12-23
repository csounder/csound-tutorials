<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3203.csd: The Cymbal as a Waveform
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; READ THE TABLE WITH THE SAMPLE P4 TIMES PER SECOND
a1        oscili    p5, p4, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
f1   0  131072 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur  freq   amp
i 1    0     2    .5     .4
i 1    .5    2    .7     .4
i 1    .9    2    .3     .4
i 1    1     2    .9     .4
i 1    1.1   6    .2435  .4
i 1    1.15  8    .2477  .4
</CsScore>
</CsoundSynthesizer>
