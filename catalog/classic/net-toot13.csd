<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-toot13.csd: Toot 13
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     13
iamp      =         ampdbfs(p4) / 2  ; AMP SCALED FOR TWO SOURCES
ipluckamp =         p6               ; P6: % OF TOTAL AMPLITUDE, 1=DB AMP AS IN P4
ipluckdur =         p7*p3            ; P7: % OF TOTAL DURATION, 1=ENTIRE NOTE DURATION
ipluckoff =         p3 - ipluckdur

ifmamp    =         p8               ; P8: % OF TOTAL AMPLITUDE, 1=DB AMP AS IN P4
ifmrise   =         p9*p3            ; P9: % OF TOTAL DURATION, 1=ENTIRE NOTE DURATION
ifmdec    =         p10*p3           ; P10: % OF TOTAL DURATION
ifmoff    =         p3 - (ifmrise + ifmdec)
index     =         p11
ivibdepth =         p12
ivibrate  =         p13
iformantamp =         p14            ; P14: % OF TOTAL AMPLITUDE, 1=DB AMP AS IN P4
iformantrise =         p15*p3        ; P15: % OF TOTAL DURATION, 1=ENTIRE NOTE DURATION
iformantdec =         p3 - iformantrise

kpluck    linseg    ipluckamp, ipluckdur, 0, ipluckoff, 0
apluck1   pluck     iamp, p5, p5, 0, 1
apluck2   pluck     iamp, p5*1.003, p5*1.003, 0, 1
apluck    =         kpluck * (apluck1+apluck2)

kfm       linseg    0, ifmrise, ifmamp, ifmdec, 0, ifmoff, 0
kndx      =         kfm * index
afm1      foscil    iamp, p5, 1, 2, kndx, 1
afm2      foscil    iamp, p5*1.003, 1.003, 2.003, kndx, 1
afm       =         kfm * (afm1+afm2)

kformant  linseg    0, iformantrise, iformantamp, iformantdec, 0
kvib      oscil     ivibdepth, ivibrate, 1
afrmt1    fof       iamp, p5+kvib, 650, 0, 40, .003, .017, .007, 4, 1, 2, p3
afrmt2    fof       iamp, (p5*1.001)+kvib*.009, 650, 0, 40, .003, .017, .007, 10, 1, 2, p3
aformant  =         kformant * (afrmt1+afrmt2)

          outs      apluck + afm + aformant, apluck + afm + aformant
          endin
</CsInstruments>
<CsScore>
; TOOT13.SCO
f 1 0 8192 10 1  ; SINE WAVE
f 2 0 2048 19 .5 1 270 1  ; SINE QUADRANT RISE

; pluckamp = p6 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
; pluckdur = p7*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE

; fmamp = p8 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
; fmrise = p9*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE
; fmdec = p10*p3 - % OF TOTAL DURATION
; index = p11 - NUMBER OF SIGNIFICANT SIDEBANDS: P11 + 2
; vibdepth = p12
; vibrate = p13
; formantamp = p14 - % OF TOTAL AMPLITUDE, 1=DB AMP AS SPECIFIED IN P4
; formantrise = p15*p3 - % OF TOTAL DURATION, 1=ENTIRE DURATION OF NOTE
f 0 1
f 0 2
f 0 3
f 0 4
f 0 6
f 0 7
f 0 8
f 0 9
f 0 10
f 0 11
f 0 12
f 0 14
f 0 15
f 0 16
f 0 17
f 0 18
f 0 19
f 0 20
f 0 21
f 0 22
f 0 23
f 0 24
f 0 25
; ins st dur amp frq plkmp plkdr fmmp fmrs fmdc indx vbdp vbrt frmp fris
i 13  0  5   -10 200 .8    .3    .7   .2   .35  8    1    5    3    .5
i 13  5  8   -10 100 .     .4    .7   .35  .35  7    1    6    3    .7
i 13  13 13  -10 50  .     .3    .7   .2   .4   6    1    4    3    .6
e
</CsScore>
</CsoundSynthesizer>
