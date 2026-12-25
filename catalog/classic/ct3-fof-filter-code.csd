<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fof-filter-code.csd: fofilter, Written Out
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    fofilter, a, akkk

          setksmps  1

ipiosr    =         4*taninv(1)/sr       ; pi/sr
af1z1     init      0                    ; filter delays
af1z2     init      0
af2z1     init      0
af2z2     init      0

asig, kcf, kris, kdec xin

kang      =         2*ipiosr*kcf         ; pole angle
kfsc      =         sin(kang) - 3        ; freq scl
krad1     =         10^(kfsc/(kdec*sr))  ; filter radii
krad2     =         10^(kfsc/(kris*sr))

aw1       =         asig + 2*krad1*cos(kang)*af1z1 - krad1*krad1*af1z2
adec      =         aw1 - af1z2
af1z2     =         af1z1
af1z1     =         aw1

aw2       =         asig + 2*krad2*cos(kang)*af2z1 - krad2*krad2*af2z2
att       =         aw2 - af2z2
af2z2     =         af2z1
af2z1     =         aw2

          xout      adec - att

          endop

          instr     1
kfe       expseg    10, p3*0.9, 180, p3*0.1, 175
kenv      linen     1000, 0.05, p3, 0.05
asig      buzz      kenv, kfe, sr/(2*kfe), 1
afil      fofilter  asig, 900, 0.007, 0.04
          outall    afil/2521
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
i 1 0 6
</CsScore>
</CsoundSynthesizer>
