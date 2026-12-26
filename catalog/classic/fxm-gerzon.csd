<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-gerzon.csd: Stereo from Mono: Gerzon
; Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0
gkflag    init      0

          opcode    AllPass, a, a
ain       xin
; Generate stable poles
irad      exprand   0.1
irad      =         0.99 - irad
irad      limit     irad, 0, 0.99
; iang random -3.1415927, 3.1415927
iang      random    -3.1415927, 3.1415927
ireal     =         irad * cos(iang)
iimag     =         irad * sin(iang)

; Generate coefficients from poles
ia2       =         (ireal * ireal) + (iimag * iimag)
ia1       =         -2*ireal
ia0       =         1

ib0       =         ia2
ib1       =         ia1
ib2       =         ia0

aout      biquad    ain, ib0, ib1, ib2, ia0, ia1, ia2

          xout      aout
          endop

          opcode    Gerzon, aa, akk
ain, kwidth, kmode xin
a1        AllPass   ain
a2        AllPass   a1

          if kmode > 0 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 1 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 2 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 3 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 4 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 5 then
a1        AllPass   a1
a2        AllPass   a1
          endif
          if kmode > 6 then
a1        AllPass   a1
a2        AllPass   a1
          endif

aout1     =         ain*kwidth + a1
aout2     =         -a2*kwidth + a1

          xout      aout1, aout2
          endop

          instr     1                   ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1  ; the live input
gkon_gerzon init      1                 ; Gerzon method: On gerzon, 0 to 1
gkwidth_gerzon init      0.384892       ; Gerzon method: Enable, 0 to 1
gklevel_gerzon init      0.53           ; Gerzon method: Level, 0 to 1
gkmode_gerzon init      6               ; Second filter mode, 0 to 6: 2-pole | 4-pole | 6-pole | 8-pole | 10-pole | 12-pole | 14-pole
          endin

          instr     2                   ; flag filter coefficients reinit
gkflag    =         1
          turnoff
          endin

          instr     14                  ; Gerzon method
start:
          if gkon_gerzon == 1 then
aout1, aout2 Gerzon    gainput*gklevel_gerzon, gkwidth_gerzon, gkmode_gerzon
          else
aout1     =         gainput*gklevel_gerzon
aout2     =         gainput*gklevel_gerzon
          endif

          rireturn
          if gkflag == 1 then
gkflag    =         0
          reinit    start
          endif

          outs      aout1, aout2
          endin
</CsInstruments>
<CsScore>
i 1  0 30
i 14 0 30
i 2  0 1
</CsScore>
</CsoundSynthesizer>
