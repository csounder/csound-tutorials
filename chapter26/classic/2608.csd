<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2608.csd: Talking Through Instruments
; R. Erik Spjut. From The Csound Book, chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2608              ; RESONANCE DEMOS
iscale    =         p4
irespond  =         p6
aa        soundin   p5                ; SIGNAL A
ab        ftconv    aa, irespond, 1024 ; SIGNAL B IS IN A TABLE
          outall    ab*iscale
          endin
</CsInstruments>
<CsScore>
f1   0  0     -1 "marimba.aif" 0 0 0   ; a marimba
f2   0  0     -1 "pluckBass.aif" 0 0 0 ; a plucked bass
f3   0  0     -1 "piano.aif" 0 0 0     ; a piano
f4   0  0     -1 "brass.aif" 0 0 0     ; a brass section
f5   0  0     -1 "altoSax.aif" 0 0 0   ; an alto saxophone
f6   0  0     -1 "violin.aif" 0 0 0    ; a violin

; A marimba
; ins   strt   dur   scale  signal       response
i 2608  0      1.72  .035   "hello.aif"  1
i 2608  2.22   3.86  .02    "fox.aif"    1

; A plucked bass
; ins   strt   dur   scale  signal       response
i 2608  6.58   1.53  .025   "hello.aif"  2
i 2608  8.61   3.67  .011   "fox.aif"    2

; A piano
; ins   strt   dur   scale  signal       response
i 2608  12.78  1.77  .015   "hello.aif"  3
i 2608  15.05  3.91  .018   "fox.aif"    3

; A brass section
; ins   strt   dur   scale  signal       response
i 2608  19.46  1.71  .021   "hello.aif"  4
i 2608  21.67  3.85  .029   "fox.aif"    4

; An alto saxophone
; ins   strt   dur   scale  signal       response
i 2608  26.02  1.97  .014   "hello.aif"  5
i 2608  28.49  4.11  .02    "fox.aif"    5

; A violin
; ins   strt   dur   scale  signal       response
i 2608  33.1   1.93  .011   "hello.aif"  6
i 2608  35.53  4.07  .012   "fox.aif"    6
</CsScore>
</CsoundSynthesizer>
