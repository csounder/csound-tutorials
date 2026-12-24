<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-fltbuzz.csd: Buzz through a Moving Filter
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iattack   =         .01
irelease  =         .2
iwhite    =         10000
idur      =         p3
iamp      =         ampdbfs(p4)
ifund     =         p5
isweepstart =         p6
isweepend =         p7
ibandwidth =         p8
inoh      =         sr/2/ifund  ; CREATES A BANDLIMITED PULSE
ifun      =         1

kamp      linen     iamp, iattack, idur, irelease
ksweep    line      isweepstart, idur, isweepend
asig      buzz      1, ifund, inoh, ifun
afltsig   reson     asig, ksweep, ibandwidth
arampsig  =         kamp * afltsig
          outall    arampsig
          endin
</CsInstruments>
<CsScore>
; buzzflt.sco

f 1 0 4096 10 1

f 0 1
f 0 2
f 0 3
f 0 4
f 0 5

;   strt dur amp(dB) fndfrq stsweep ndsweep bndw
i 1 0    5   -22.8   200    650     650     100
i 1 0    5   -30.8   200    1100    1100    200
i 1 0    5   -35.8   200    2860    2860    600
i 1 0    5   -34.8   200    3300    3300    800
i 1 0    5   -41.8   200    4500    4500    900
e
</CsScore>
</CsoundSynthesizer>
