<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-fly-revenge.csd: Revenge of the Fly
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    GaussTrig, a, aaa
adev, afreq, aamp xin
          setksmps  1
kdev      downsamp  adev
kfreq     downsamp  afreq
kamp      downsamp  aamp
krange    =         kfreq*kdev
kgauss    gauss     krange
kgauss    =         (kfreq+kgauss)
kgauss    limit     kgauss, .0001, sr/2
kintrvl   =         1/kgauss
ares      mpulse    kamp, kintrvl
          xout      ares
          endop

          instr     1

          seed      0

kRandifreq1 linseg    15, 20, 10, 5, .2
kRandifreq2 linseg    4.5, 20, 2.9, 5, .2
kshift    linseg    200, 20, 600, 2, 1000
aenv      linseg    0, .1, 1, 21, 1, 2, 0
kdeviation linseg    0.02, 19, 0, 7, .2

kfreq     gaussi    .2, 1, kRandifreq1
kfreq     =         ((kfreq+.2)*300)+kshift

ares      gausstrig .2, kfreq, kdeviation

irange    =         .5
kpan      gaussi    irange, 1, kRandifreq2
kpan      =         ((kpan+irange)+(irange/3.83))*.5

irange2   =         .5
again     gaussi    irange2, .5, kRandifreq2
again     =         (again+irange2)+(irange2/3.83)
aout1, aout2 pan2      ares*again*aenv, kpan, 1

          outs      aout1*.87, aout2*.87

          endin

          instr     2
aenv      expseg    1, p3, 0.001  ; used for both deviation and amplitude
afreq     expseg    p4, p3, p5    ; controling the input frequency
aresL     GaussTrig aenv, afreq, aenv*p6
aresR     GaussTrig aenv, afreq, aenv*p6
          outs      aresL*.87, aresR*.87
          endin
</CsInstruments>
<CsScore>
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25
i 1 0 25

{100 nn
;   start       duration                                      freqStart                                      freqEnd gain
i 2 [$nn/40+19] [( (.01) +  ((1)-(.01))*(($nn))/((100)-1)  )] [( (20) +  ((2000)-(20))*(($nn))/((100)-1)  )]
    100     .4
}
</CsScore>
</CsoundSynthesizer>
