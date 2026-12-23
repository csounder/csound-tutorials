<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1302.csd: Stereo Granular Synthesis of a Seashore
; Allan S. C. Lee. From The Csound Book, chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1302                 ; STEREO GRANULAR WITH COMMON AMPLITUDE ENVELOPE
k1        linseg    0, .05*p3, 1, .9*p3, 1, .05*p3, 0   ; COMMON AMPLITUDE ENVELOPE
a1        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25
a2        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20+.17, p21, p22, p23, p24, p25
          outch     1, a1, 2, a2
          endin
</CsInstruments>
<CsScore>
f1   0  524288 1 "seashore.aif" 0 4 0 ; four seconds of a seashore

; AT THE ORIGINAL SPEED
; ins   strt  dur  amp   voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1302  0     8    0.21  12      1      1     0    1   4       0     0        4       0.01  30      .05   30       20   20   0.39  1       1.42    0.29    4       0

; FOUR TIMES SLOWER
; ins   strt  dur  amp   voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1302  10    16   0.21  12      .25    1     0    1   4       0     0        4       0.01  30      .05   30       20   20   0.39  1       1.42    0.29    4       0
</CsScore>
</CsoundSynthesizer>
