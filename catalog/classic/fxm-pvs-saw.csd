<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-pvs-saw.csd: Voice Control
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
kscale    =         1
ikeepform =         0
igain     =         1
ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                   ; von-Hann window
fftin     pvsanal   ain*1.5, ifftsize, ioverlap, iwinsize, iwinshape
kfr, kamp pvspitch  fftin, 0.01
kfr       portk     kfr, .000005
kamp      portk     kamp, .00005
asynth    oscil3    kamp, kfr*kscale, 1
asynth    tone      asynth, 1000
a1        =         asynth*1.15         ; louder please
          outall    a1*.52
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .333333 .25
i 1 0 30
</CsScore>
</CsoundSynthesizer>
