<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2606.csd: Highpass Filters
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2606              ; HIGHPASS DEMOS
iscale    =         p4
irespond  =         p6
aa        soundin   p5                ; SIGNAL A
ab        ftconv    aa, irespond, 1024 ; SIGNAL B IS IN A TABLE
          outall    ab*iscale
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "highPass300Hz.aif" 0 0 0 ; a highpass filter at 300 Hz
f2   0  0     -1 "highPass1kHz.aif" 0 0 0  ; a highpass filter at 1 kHz
f3   0  0     -1 "highPass3kHz.aif" 0 0 0  ; a highpass filter at 3 kHz
f4   0  0     -1 "cymbal.aif" 0 0 0        ; a cymbal

; A highpass filter at 300 Hz
; ins   strt   dur   scale  signal       response
i 2606  0      0.72  .92    "hello.aif"  1
i 2606  1.22   2.86  .92    "fox.aif"    1

; A highpass filter at 1 kHz
; ins   strt   dur   scale  signal       response
i 2606  4.58   0.72  1.4    "hello.aif"  2
i 2606  5.8    2.86  2      "fox.aif"    2

; A highpass filter at 3 kHz
; ins   strt   dur   scale  signal       response
i 2606  9.16   0.72  6      "hello.aif"  3
i 2606  10.38  2.86  2.4    "fox.aif"    3

; A cymbal
; ins   strt   dur   scale  signal       response
i 2606  13.74  2.17  .057   "hello.aif"  4
i 2606  16.41  4.31  .054   "fox.aif"    4
</CsScore>
</CsoundSynthesizer>
