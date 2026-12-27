<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-two-read-heads.csd: Two Read Heads
; Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gi1       ftgen     1, 0, 4096, 2, 0
gi2       ftgen     2, 0, 4096, 9, 0.5, 1, 0

          opcode    PitchShifter, a, akkii
          setksmps  1

asig, kpsc, kfdb, ifn, iwin xin

ilen      =         ftlen(ifn)
ihl       =         ilen/2
krp       init      0
kwp       init      0
awp       =         kwp

kbsdiff   =         abs(krp - kwp)

          if kbsdiff > ihl then
          if krp > kwp then
kbsdiff   =         kwp+ilen - krp
          else
kbsdiff   =         krp+ilen - kwp
          endif
          endif

kenv      table     kbsdiff, iwin

as1       table     krp, ifn, 0, 0, 1
as2       table     krp, ifn, 0, ihl, 1
amix      =         as1*kenv + as2*(1-kenv)
          tablew    asig+amix*kfdb, awp, ifn

kwp       =         kwp + 1
krp       =         krp + kpsc
          if kwp > ilen then
kwp       =         0
          endif
          if krp > ilen then
krp       =         0
          endif

          xout      amix
          endop

          instr     1
kShift    init      .5                  ; Speed of the read heads, 0.25 to 2
kFeed     init      .5                  ; Feedback, 0 to 0.95
kMix      init      .6                  ; Mix, 0 to 1
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
ashift    PitchShifter ain, kShift, kFeed, gi1, gi2
aout      =         ain*(1-kMix)+ashift*kMix
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
