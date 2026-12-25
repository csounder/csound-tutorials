<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-diskinsampler.csd: Diskin Sampler
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

ichnum    =         1      ; ichnum
ioffset   =         0      ; ioffset
ioffset   =         ioffset / 1000

kgain_    init      -12    ; kgain
kgain     =         kgain_
kgain     =         ampdbfs(kgain)

iampvel   =         1*p5/127

iatk      =         0.002  ; iatk
idcy      =         0.002  ; idcy
isus      =         1      ; isus
irel      =         0.008  ; irel
kampenv   madsr     iatk, idcy, isus, irel

kamp      =         kgain * iampvel * kampenv

inotenum  =         p4
ibase     =         60     ; ibase
ifm       =         powoftwo((inotenum - ibase) / 12)

kpb       init      0

ipbrng    =         2      ; ipbrng
kpb       =         powoftwo(kpb * ipbrng / 12)

kpitch    =         ifm * kpb

Sfile     strcpy    "flute.aiff"
          if ichnum = 1 then
asig      diskin2   Sfile, kpitch, ioffset
asigL     =         asig
asigR     =         asig
          else
asigL, asigR diskin2   Sfile, kpitch, ioffset
          endif

asigL     =         asigL * kamp
asigR     =         asigR * kamp
          outs      asigL*9.3, asigR*9.3

          endin
</CsInstruments>
<CsScore>
t 0 120  ; BPM
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
