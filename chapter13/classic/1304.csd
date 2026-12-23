<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1304.csd: Quad Granular Synthesis
; Allan S. C. Lee. From The Csound Book, chapter 13. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1304                 ; QUAD GRANULAR
k1        linseg    0, .05*p3, 1, .9*p3, 1, .05*p3, 0   ; COMMON AMPLITUDE ENVELOPE
a1        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21, p22, p23, p24, p25
a2        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20+.17, p21, p22, p23, p24, p25
a3        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20+.13, p21, p22, p23, p24, p25
a4        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20+.33, p21, p22, p23, p24, p25
; FOR FOUR SPEAKERS, SET nchnls = 4 IN THE HEADER AND USE:  outq a1, a2, a3, a4
          outch     1, (a1+a3)*.7, 2, (a2+a4)*.7 ; TWO SPEAKERS: FRONT AND BACK TOGETHER
          endin
</CsInstruments>
<CsScore>
f1   0  524288 1 "sine220.aif" 0 4 0 ; a 220 Hz sine tone

; GRAINS OF 5 MS, GAPS OF 100 MS
; ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  0     10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .005  30       20   20   0.39  1       1.42    0.29    4       0

; GRAINS OF 50 MS, GAPS OF 100 MS
; ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  12    10   0.105  12      1      1     0    1   4       0     0        10      0.1   30      .05   30       20   20   0.39  1       1.42    0.29    4       0

; GRAINS OF 50 MS, GAPS OF 10 MS
; ins   strt  dur  amp    voices  ratio  mode  thd  fn  pshift  skip  skip_os  length  gap   gap_os  size  size_os  att  dec  seed  pitch1  pitch2  pitch3  pitch4  fnenv
i 1304  24    10   0.105  12      1      1     0    1   4       0     0        10      0.01  30      .05   30       20   20   0.39  1       1.42    0.29    4       0
</CsScore>
</CsoundSynthesizer>
