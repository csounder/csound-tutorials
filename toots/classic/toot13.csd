<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; toot13.csd - Spectral Fusion
; from An Instrument Design TOOTorial by Dr. Richard Boulanger
; CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr 13
iamp      =         ampdbfs(p4) / 2          ; amp scaled for two sources
ipluckamp =         p6                       ; p6: % of total amplitude, 1=dBFS as in p4
ipluckdur =         p7*p3                    ; p7: % of total duration, 1=entire note duration
ipluckoff =         p3 - ipluckdur

ifmamp    =         p8                       ; p8: % of total amplitude, 1=dBFS as in p4
ifmrise   =         p9*p3                    ; p9: % of total duration, 1=entire note duration
ifmdec    =         p10*p3                   ; p10: % of total duration
ifmoff    =         p3 - (ifmrise + ifmdec)
index     =         p11
ivibdepth =         p12
ivibrate  =         p13
ifrmntamp =         p14                      ; p14: % of total amplitude, 1=dBFS as in p4
ifrmntris =         p15*p3                   ; p15: % of total duration, 1=entire note duration
ifrmntdec =         p3 - ifrmntris

kpluck    linseg    ipluckamp, ipluckdur, 0, ipluckoff, 0
apluck1   pluck     iamp, p5, p5, 0, 1
apluck2   pluck     iamp, p5*1.003, p5*1.003, 0, 1
apluck    =         kpluck * (apluck1+apluck2)

kfm       linseg    0, ifmrise, ifmamp, ifmdec, 0, ifmoff, 0
kndx      =         kfm * index
afm1      foscil    iamp, p5, 1, 2, kndx, 1
afm2      foscil    iamp, p5*1.003, 1.003, 2.003, kndx, 1
afm       =         kfm * (afm1+afm2)

kformant  linseg    0, ifrmntris, ifrmntamp, ifrmntdec, 0
kvib      oscil     ivibdepth, ivibrate, 1
afrmt1    fof       iamp, p5+kvib, 650, 0, 40, .003, .017, .007, 4, 1, 2, p3
afrmt2    fof       iamp, (p5*1.001)+kvib*.009, 650, 0, 40, .003, .017, .007, 10, 1, 2, p3
aformant  =         kformant * (afrmt1+afrmt2)

          outall    apluck + afm + aformant
          endin

</CsInstruments>
<CsScore>
f1   0    8192 10   1                        ; Sine
f2   0    2048 19   0.5  1    270  1         ; Sigmoid rise

;ins st dur dBFS frq plkmp plkdr fmmp  fmrs   fmdc indx vbdp      vbrt frmp fris
i13  0   5  -10 200  .8   .3     .7   .2     .35    8     1      5      3   .5
i13  5   8  -10 100  .    .4     .7   .35    .35    7     1      6      3   .7
i13 13  13  -10 50   .    .3     .7   .2     .4     6     1      4      3   .6

e

</CsScore>
</CsoundSynthesizer>
