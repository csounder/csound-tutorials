<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-array-melody.csd: Melodies in an Array
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iArr[]    fillarray p6, p7, p8, p9
amod      oscil     1, 2, iArr
aout      oscili    p4, p5*amod
          outall    linenr(aout, .02, .1, .01)
          endin
</CsInstruments>
<CsScore>
i 1 0 2 .5 440 1 2    1.5  1.25
i 1 2 2 .5 440 1 1.5  2    1.25
i 1 4 2 .5 440 1 1.5  1.25 2
i 1 6 2 .5 440 1 1.25 1.5  2
e
</CsScore>
</CsoundSynthesizer>
