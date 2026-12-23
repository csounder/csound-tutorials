<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2609.csd: Cross Synthesis
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2609              ; MUSIC DEMOS
iscale    =         p4
irespond  =         p6
aa        soundin   p5                ; SIGNAL A
ab        ftconv    aa, irespond, 1024 ; SIGNAL B IS IN A TABLE
          outall    ab*iscale
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "5th.aif" 0 0 0      ; Beethoven, Fifth Symphony
f2   0  0     -1 "wilmTell.aif" 0 0 0 ; Rossini, William Tell

; Beethoven, Fifth Symphony
; ins   strt   dur   scale  signal       response
i 2609  0      3.65  .0041  "hello.aif"  1
i 2609  4.15   5.79  .0056  "fox.aif"    1

; Rossini, William Tell
; ins   strt   dur   scale  signal       response
i 2609  10.44  2.18  .0094  "hello.aif"  2
i 2609  13.12  4.32  .0099  "fox.aif"    2
</CsScore>
</CsoundSynthesizer>
