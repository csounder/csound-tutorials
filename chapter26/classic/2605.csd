<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2605.csd: Lowpass Filters
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2605              ; LOWPASS DEMOS
iscale    =         p4
irespond  =         p6
aa        soundin   p5                ; SIGNAL A
ab        ftconv    aa, irespond, 1024 ; SIGNAL B IS IN A TABLE
          outall    ab*iscale
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "lowPass3kHz.aif" 0 0 0  ; a lowpass filter at 3 kHz
f2   0  0     -1 "lowPass1kHz.aif" 0 0 0  ; a lowpass filter at 1 kHz
f3   0  0     -1 "lowPass300Hz.aif" 0 0 0 ; a lowpass filter at 300 Hz
f4   0  0     -1 "rimShot.aif" 0 0 0      ; a rim shot
f5   0  0     -1 "bassDrum.aif" 0 0 0     ; a bass drum

; A lowpass filter at 3 kHz
; ins   strt   dur   scale  signal       response
i 2605  0      0.72  .1     "hello.aif"  1
i 2605  1.22   2.86  .1     "fox.aif"    1

; A lowpass filter at 1 kHz
; ins   strt   dur   scale  signal       response
i 2605  4.58   0.72  .041   "hello.aif"  2
i 2605  5.8    2.86  .041   "fox.aif"    2

; A lowpass filter at 300 Hz
; ins   strt   dur   scale  signal       response
i 2605  9.16   0.72  .038   "hello.aif"  3
i 2605  10.38  2.86  .037   "fox.aif"    3

; A rim shot
; ins   strt   dur   scale  signal       response
i 2605  13.74  1.16  .018   "hello.aif"  4
i 2605  15.4   3.3   .018   "fox.aif"    4

; A bass drum
; ins   strt   dur   scale  signal       response
i 2605  19.2   0.8   .035   "hello.aif"  5
i 2605  20.5   2.95  .016   "fox.aif"    5
</CsScore>
</CsoundSynthesizer>
