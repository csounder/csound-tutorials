<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen10-wave.csd: GEN10: Add Harmonics
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giwave    ftgen     1, 0, 4096, 10, 0   ; GEN10 generated wave

          instr     1
; read in widgets
gkstr1    init      1                   ; Strengths: 1, -1 to 1
gkstr2    init      0                   ; Strengths: 2, -1 to 1
gkstr3    init      0                   ; Strengths: 3, -1 to 1
gkstr4    init      0                   ; Strengths: 4, -1 to 1
gkstr5    init      0                   ; Strengths: 5, -1 to 1
gkstr6    init      0                   ; Strengths: 6, -1 to 1
gkstr7    init      0                   ; Strengths: 7, -1 to 1
gkstr8    init      0                   ; Strengths: 8, -1 to 1

gkmute1   init      0                   ; Mutes: 1
gkmute2   init      0                   ; Mutes: 2
gkmute3   init      0                   ; Mutes: 3
gkmute4   init      0                   ; Mutes: 4
gkmute5   init      0                   ; Mutes: 5
gkmute6   init      0                   ; Mutes: 6
gkmute7   init      0                   ; Mutes: 7
gkmute8   init      0                   ; Mutes: 8

gksolo1   init      0                   ; Solos: 1
gksolo2   init      0                   ; Solos: 2
gksolo3   init      0                   ; Solos: 3
gksolo4   init      0                   ; Solos: 4
gksolo5   init      0                   ; Solos: 5
gksolo6   init      0                   ; Solos: 6
gksolo7   init      0                   ; Solos: 7
gksolo8   init      0                   ; Solos: 8

kSoloSum  =         gksolo1+gksolo2+gksolo3+gksolo4+gksolo5+gksolo6+gksolo7+gksolo8 ; sum of all solo buttons

          if gksolo1==1 then
kstatus1  =         1
          elseif kSoloSum>0 then
kstatus1  =         0
          else
kstatus1  =         (1-gkmute1)
          endif                         ; expand macro
          if gksolo2==1 then
kstatus2  =         1
          elseif kSoloSum>0 then
kstatus2  =         0
          else
kstatus2  =         (1-gkmute2)
          endif
          if gksolo3==1 then
kstatus3  =         1
          elseif kSoloSum>0 then
kstatus3  =         0
          else
kstatus3  =         (1-gkmute3)
          endif
          if gksolo4==1 then
kstatus4  =         1
          elseif kSoloSum>0 then
kstatus4  =         0
          else
kstatus4  =         (1-gkmute4)
          endif
          if gksolo5==1 then
kstatus5  =         1
          elseif kSoloSum>0 then
kstatus5  =         0
          else
kstatus5  =         (1-gkmute5)
          endif
          if gksolo6==1 then
kstatus6  =         1
          elseif kSoloSum>0 then
kstatus6  =         0
          else
kstatus6  =         (1-gkmute6)
          endif
          if gksolo7==1 then
kstatus7  =         1
          elseif kSoloSum>0 then
kstatus7  =         0
          else
kstatus7  =         (1-gkmute7)
          endif
          if gksolo8==1 then
kstatus8  =         1
          elseif kSoloSum>0 then
kstatus8  =         0
          else
kstatus8  =         (1-gkmute8)
          endif
; generate a trigger if any of the input variables changes
ktrig     changed   gkstr1, gkstr2, gkstr3, gkstr4, gkstr5, gkstr6, gkstr7, gkstr8, kstatus1, kstatus2, kstatus3, \
                      kstatus4, kstatus5, kstatus6, kstatus7, kstatus8
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
giwave    ftgen     1, 0, 4096, 10, i(gkstr1)*i(kstatus1), i(gkstr2)*i(kstatus2), i(gkstr3)*i(kstatus3), \
                      i(gkstr4)*i(kstatus4), i(gkstr5)*i(kstatus5), i(gkstr6)*i(kstatus6), i(gkstr7)*i(kstatus7), \
                      i(gkstr8)*i(kstatus8)
          rireturn
          if ktrig==1 then
          chnset    "tablenumber(1)", "table1" ; update table display
          endif
          endin

          instr     3
icps      =         cpsmidinn(p4)       ; CPS from midi note played
iamp      =         0.5*p5/127          ; amplitude from midi note velocity
a1        oscili    iamp, icps, giwave  ; audio oscillator read GEN10 wave created
aenv      linsegr   0, 0.01, 1, 0.1, 0  ; amplitude envelope to prevent clicks
a1        =         a1 * aenv           ; apply envelope
          outs      a1, a1              ; send audio to outputs
          endin
</CsInstruments>
<CsScore>
i 1 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
