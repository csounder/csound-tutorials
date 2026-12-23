<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4202.csd: Dynamic Granulation
; Derek Pierce. From The Csound Book, CD-ROM chapter 42. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2                 ; DYNAMIC GRANULATION
k1        linseg    0, 1, 1, p3-4, 1, 3, 0
k2        expseg    .2, p3/8*2, .2, p3/8*6, .002 ; THE GAP GETS SHORTER
k3        expseg    .3, p3/2, .03, p3/2, .002 ; THE GRAINS GET SHORTER
a1        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, k2, p15, k3, p17, p18, p19, p20, p21, p22, p23, p24
a2        granule   p4*k1, p5, p6, p7, p8, p9, p10, p11, p12, p13, k2, p15, k3, p17, p18, p19, p20+.07, p21, p22, p23, p24
          outch     1, a1, 2, a2
          endin
</CsInstruments>
<CsScore>
f1   0  524288 1 "cage.wav" 0 0 1 ; THE VOICE OF JOHN CAGE

; ins  strt  dur  amp    voices  ratio  mode  thr  func  shift  skip  skipR  len  gap   gapR  size  sizeR  att  dec  seed  p1  p2    p3   p4
i 2    0     30   0.305  40      0.5    0     0    1     4      0     0.05   3    0.01  50    0.02  50     30   30   0.45  1   1.42  .29  2
</CsScore>
</CsoundSynthesizer>
