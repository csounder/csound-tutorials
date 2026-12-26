<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-orban.csd: Stereo from Mono: Orban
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

          opcode    Orban, aa, akk
ain, kwidth, kmode xin
; ; Cascade two filters to create a 4-pole all-pass
a1        AllPass   ain
a1        AllPass   a1

a2        AllPass   ain
          if kmode == 1 then
a2        AllPass   a2
          endif

aout1     =         a1*kwidth + a2
aout2     =         - a1*kwidth + a2

          xout      aout1, aout2
          endop

          instr     1                   ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1  ; the live input
gkon_orban init      0                  ; on_orban, 0 to 1
gkwidth_orban init      0.432           ; width_orban, 0 to 1
gklevel_orban init      1               ; level_orban, 0 to 1
gkmode_orban init      0                ; mode_orban, 0 to 1: 2-pole | 4-pole
          endin

          instr     2                   ; flag filter coefficients reinit
gkflag    =         1
          turnoff
          endin

          instr     13                  ; Orban method
start:
          if gkon_orban == 1 then
aout1, aout2 Orban     gainput*gklevel_orban, gkwidth_orban, gkmode_orban
          else
aout1     =         gainput*gklevel_orban
aout2     =         gainput*gklevel_orban
          endif

          rireturn
          if gkflag == 1 then
gkflag    =         0
          reinit    start
          endif

          outs      aout1*.85, aout2*.85
          endin
</CsInstruments>
<CsScore>
i 1  0 30
i 13 0 30
i 2  0 1
</CsScore>
</CsoundSynthesizer>
