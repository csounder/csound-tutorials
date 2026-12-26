<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-brownian-string.csd: A String in a Heat Bath
; Reiner Zorn. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; 'Buses' for collecting voices:
gaLeft    init      0
gaRight   init      0

          opcode    verlet, ak, kkkikkii
; This opcode does the Verlet calculation. It also handles the attack phase.
; But the release handling is left to the caller.
ka, kb, kc, ik, knlin, kaa, iattlim, invert xin

          setksmps  1

idelta    =         1/sr
idp2      =         idelta*idelta

apos0     init      0
apos1     init      1e-7
aposl     init      1e-7

katt      init      1
          if (katt>0) then
ka        =         kaa
kb        =         0
          endif

aeta      random    -1.7320508, 1.7320508
          if invert==0 then
afor      =         - ik * ( 1 + knlin*apos1*apos1 ) * apos1
          else
afor      =         - ik * ( apos1*apos1 - knlin ) * apos1
          endif
apos      =         apos1 + ka*(apos1-apos0) + kc*(afor+kb*aeta)
apos0     =         apos1
apos1     =         apos

krms      =         rms(apos)
          if (katt>0) then
; printsk "A: %g %g %g %g %g \n", timeinsts(), ka, kb, kc, k(apos1)
          if (abs(k(apos-apos0))>iattlim) then
katt      =         0

          endif
          else
; printks "   %g %g %g %g %g \n", 0.1, timeinsts(), ka, kb, kc, k(apos1)
          endif

          xout      apos, katt

          endop

          instr     1

          xtratim   10

iimpact   =         1    ; Impact, 0 to 1
iattt     =         0.02 ; Attack, 0.001 to 1
izeta     =         .8   ; Damping, 0 to 100
izetar    =         10   ; D release, 0 to 1000
ktemp0    =         .02  ; Temperature, 0 to 300
itempr    =         0.5  ; T release, 0 to 10
knlin     init      .4   ; Nonlinearity, 0 to 100
istereo   =         0    ; Stereo, 0 to 1: off | on
invert    =         0    ; Invert, 0 to 1: off | on

ktempe    expsegr   1, 10, 1, itempr, 1e-10
iom       =         6.28318531*cpsmidinn(p4)
ik        =         iom*iom
ktemp0    =         ktemp0 * ik
idelta    =         1/sr
idp2      =         idelta*idelta
iattz     =         15.42/iattt

iattlim   =         0.5*iimpact*iom*idelta*(p5/127*0dbfs)
ktemp     =         ktempe*ktemp0
          if (release()==0) then
kzeta     =         izeta
          else
kzeta     =         izeta+izetar
          endif
kzd       =         kzeta*idelta
ka        =         exp(-kzd)
iaa       =         exp(iattz*idelta)
kb        =         sqrt(2*kzeta*ktemp*sr)
          if (abs(kzd)>1e-6) then
kc        =         (1-ka)/(sr*kzeta)
          else
kc        =         idp2
          endif
          if (release()==0) then
kaa       =         iaa
          else
kaa       =         ka
          endif
koff      init      0
azero     init      0

          if (koff==0) then
aposl, katt verlet    ka, kb, kc, ik, knlin, kaa, iattlim, invert
krms      =         rms(aposl)
; printks "RMS: %.7f\n", 0.1, krms
          if ((katt==0)&&(krms<1e-6)) then
koff      =         1
          endif
          if (invert==0) then
          if (istereo==0) then
gaLeft    =         gaLeft + aposl
gaRight   =         gaRight + aposl
          else
aposr, katt verlet    ka, kb, kc, ik, knlin, kaa, iattlim, invert
gaLeft    =         gaLeft + aposl
gaRight   =         gaRight + aposr
          endif
          else
; For 'invert' DC has to be blocked.
          if (istereo==0) then
gaLeft    =         gaLeft + dcblock(aposl)
gaRight   =         gaRight + dcblock(aposl)
          else
aposr, katt verlet    ka, kb, kc, ik, knlin, kaa, iattlim, invert
gaLeft    =         gaLeft + dcblock(aposl)
gaRight   =         gaRight + dcblock(aposr)
          endif
          endif
          endif

          endin

          instr     110

kVolume   init      1    ; Volume, 0.01 to 10
invert    =         0    ; Invert, 0 to 1: off | on

aLeft     =         kVolume*gaLeft
aRight    =         kVolume*gaRight
; protects your ears:
aLeftc    limit     aLeft, -10, +10
aRightc   limit     aRight, -10, +10
          outs      aLeftc*.56, aRightc*.56

          clear     gaLeft
          clear     gaRight

          endin
</CsInstruments>
<CsScore>
i 110 0 12
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.55 48 100
i 1 0.6 0.55 55 80
i 1 1.2 0.55 60 90
i 1 1.8 0.55 63 85
i 1 2.4 0.55 67 95
i 1 3   0.55 72 110
i 1 3.6 0.55 70 90
i 1 4.2 1.1  67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
