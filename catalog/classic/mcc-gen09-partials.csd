<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen09-partials.csd: GEN09: Any Partial You Like
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicos     ftgen     0, 0, 4096, 11, 1   ; COSINE WAVE (USED BY THE LFOS)
gieqffn   ftgen     0, 0, 4097, 7, -1, 4096, 1
gieqlfn   ftgen     0, 0, 4097, 7, -1, 4096, 1
gieqqfn   ftgen     0, 0, 4097, 7, -1, 4096, 1

          instr     1
; read in widgets
gkpn1     init      1                   ; Partial numbers: 1, 1 to 200
gkpn2     init      2                   ; Partial numbers: 2, 1 to 200
gkpn3     init      3                   ; Partial numbers: 3, 1 to 200
gkpn4     init      4                   ; Partial numbers: 4, 1 to 200
gkpn5     init      5                   ; Partial numbers: 5, 1 to 200
gkpn6     init      6                   ; Partial numbers: 6, 1 to 200
gkpn7     init      7                   ; Partial numbers: 7, 1 to 200
gkpn8     init      8                   ; Partial numbers: 8, 1 to 200

gkstr1    init      1                   ; Strengths: 1, 0 to 1
gkstr2    init      0.5                 ; Strengths: 2, 0 to 1
gkstr3    init      0.3                 ; Strengths: 3, 0 to 1
gkstr4    init      0.25                ; Strengths: 4, 0 to 1
gkstr5    init      0.2                 ; Strengths: 5, 0 to 1
gkstr6    init      0.16                ; Strengths: 6, 0 to 1
gkstr7    init      0.14287             ; Strengths: 7, 0 to 1
gkstr8    init      0.125               ; Strengths: 8, 0 to 1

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

kSoloSum  =         gksolo1+gksolo2+gksolo3+gksolo4+gksolo5+gksolo6+gksolo7+gksolo8

          if gksolo1==1 then
kstatus1  =         1
          elseif kSoloSum>0 then
kstatus1  =         0
          else
kstatus1  =         (1-gkmute1)
          endif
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

gkph1     init      0                   ; Phases: 1, 0 to 360
gkph2     init      0                   ; Phases: 2, 0 to 360
gkph3     init      0                   ; Phases: 3, 0 to 360
gkph4     init      0                   ; Phases: 4, 0 to 360
gkph5     init      0                   ; Phases: 5, 0 to 360
gkph6     init      0                   ; Phases: 6, 0 to 360
gkph7     init      0                   ; Phases: 7, 0 to 360
gkph8     init      0                   ; Phases: 8, 0 to 360

gkbase    init      1                   ; Base, 0 to 200
gkint     init      2                   ; Int, 0 to 200
gkopcode  init      3                   ; opcode

; if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
ktrig     changed   gkpn1, gkpn2, gkpn3, gkpn4, gkpn5, gkpn6, gkpn7, gkpn8, gkstr1, gkstr2, gkstr3, gkstr4, gkstr5, \
                      gkstr6, gkstr7, gkstr8, kstatus1, kstatus2, kstatus3, kstatus4, kstatus5, kstatus6, kstatus7, \
                      kstatus8, gkph1, gkph2, gkph3, gkph4, gkph5, gkph6, gkph7, gkph8, gkbase, gkint

          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
; Update function tables.
gi1       ftgen     1, 0, 32, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi2       ftgen     2, 0, 64, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi3       ftgen     3, 0, 128, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi4       ftgen     4, 0, 256, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi5       ftgen     5, 0, 512, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi6       ftgen     6, 0, 1024, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi7       ftgen     7, 0, 2048, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi8       ftgen     8, 0, 4096, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
gi9       ftgen     9, 0, 8192, 9, i(gkbase)+i(gkpn1), i(gkstr1)*i(kstatus1), i(gkph1), i(gkbase)+i(gkpn2)+i(gkint), \
                      i(gkstr2)*i(kstatus2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3)*i(kstatus3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4)*i(kstatus4), i(gkph4), \
                      i(gkbase)+i(gkpn5)+(i(gkint)*4), i(gkstr5)*i(kstatus5), i(gkph5), \
                      i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6)*i(kstatus6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7)*i(kstatus7), i(gkph7), \
                      i(gkbase)+i(gkpn8)+(i(gkint)*7), i(gkstr8)*i(kstatus8), i(gkph8)
          rireturn
          if ktrig==1 then
          chnset    "tablenumber(8)", "table" ; update table display
          endif
; update "P.N.1-8" (partial numbers) value display boxes.
          chnset    i(gkbase)+i(gkpn1), "pn1_out"
          chnset    i(gkbase)+i(gkpn2)+i(gkint), "pn2_out"
          chnset    i(gkbase)+i(gkpn3)+(i(gkint)*2), "pn3_out"
          chnset    i(gkbase)+i(gkpn4)+(i(gkint)*3), "pn4_out"
          chnset    i(gkbase)+i(gkpn5)+(i(gkint)*4), "pn5_out"
          chnset    i(gkbase)+i(gkpn6)+(i(gkint)*5), "pn6_out"
          chnset    i(gkbase)+i(gkpn7)+(i(gkint)*6), "pn7_out"
          chnset    i(gkbase)+i(gkpn8)+(i(gkint)*7), "pn8_out"
gkscal    min       gkbase+gkpn1, gkbase+gkpn2, gkbase+gkpn3, gkbase+gkpn4, gkbase+gkpn5, gkbase+gkpn6, gkbase+gkpn7, gkbase+gkpn8
          rireturn

kexport   init      0                   ; Export
ktrig     changed   kexport
          schedkwhen ktrig, 0, 0, 4, 0, 0.01

gktabsize init      9                   ; init pass value for gktabsize
          endin

          instr     3                   ; sound producing instrument

gktabsize init      9                   ; tabsize

icps      =         cpsmidinn(p4)       ; CPS from midi note played
iamp      =         0.3*p5/127          ; amplitude from midi note velocity
ifn       init      i(gktabsize)        ; function table to be used by the oscillator. This will be dependent upon tables size selected.

kvoices   init      8                   ; Voices, 1 to 20
ktrig     changed   kvoices
          if ktrig==1 then
          reinit    update
          endif
update:
ivoices   init      i(kvoices)
iscal     =         i(gkscal)
aenv      linsegr   0, 0.01, 1, 0.1, 0  ; amplitude envelope to prevent clicks

          if ivoices==1 then
          if gkopcode==1 then           ; if option 1 is selected by the "Opcode" combo box...
asig      oscil     iamp, icps/gkscal, ifn ; use oscil
          elseif gkopcode==2 then       ; if option 2 is selected by the "Opcode" combo box...
asig      oscili    iamp, icps/gkscal, ifn ; use oscili
          elseif gkopcode==3 then       ; if option 3 is selected by the "Opcode" combo box...
asig      poscil    iamp, icps/gkscal, ifn ; use poscil
          endif                         ; end of conditional
asig      =         asig * aenv         ; apply envelope
          outs      asig*2.5, asig*2.5
          else
kwave     init      ifn
kspread   init      0.05                ; Spread, 0 to 1
kspeed    init      1.5                 ; Speed, 0 to 100
; OUTPUT OPCODE  CPS  | AMD  |    FMD    |  PMD  | OVERLAPS   | SEED | L1MINF  | L1MAXF  | L2MINF  | L2MAXF  | LFOMODE | EQMINF  | EQMAXF | EQMINL | EQMAXL | EQMINQ | EQMAXQ  | EQMODE | KFN  | L1FN | L2FN | EQFFN  | EQLF   |  EQQFN |  TABL  | OUTFN
aL        oscbnk    icps/(gkscal), 0, 0, kspread, ivoices, rnd(1), 0, kspeed, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, \
                      kwave, gicos, gicos, gieqffn, gieqlfn, gieqqfn
aR        oscbnk    icps/(gkscal), 0, 0, -kspread, ivoices, rnd(1), 0, -kspeed, 0, 0, 238, 0, 8000, 1, 1, 1, 1, -1, \
                      kwave, gicos, gicos, gieqffn, gieqlfn, gieqqfn
aL        =         (aL * aenv * iamp) / (ivoices^0.5) ; apply envelope
aR        =         (aR * aenv * iamp) / (ivoices^0.5) ; apply envelope
          outs      aL*2.5, aR*2.5
          endif
          endin

          instr     4
ifn       =         8                   ; tabsize
isize     =         ftlen(ifn)
          fprints   "GEN09Table.txt", "giGEN09wave ftgen 0, 0, %d, 9, %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f, \
                      %d, %f, %f, %d, %f, %f, %d, %f, %f, %d, %f, %f", isize, i(gkbase)+i(gkpn1), i(gkstr1), i(gkph1), \
                      i(gkbase)+i(gkpn2)+i(gkint), i(gkstr2), i(gkph2), i(gkbase)+i(gkpn3)+(i(gkint)*2), i(gkstr3), \
                      i(gkph3), i(gkbase)+i(gkpn4)+(i(gkint)*3), i(gkstr4), i(gkph4), i(gkbase)+i(gkpn5)+(i(gkint)*4), \
                      i(gkstr5), i(gkph5), i(gkbase)+i(gkpn6)+(i(gkint)*5), i(gkstr6), i(gkph6), \
                      i(gkbase)+i(gkpn7)+(i(gkint)*6), i(gkstr7), i(gkph7), i(gkbase)+i(gkpn8)+(i(gkint)*7), \
                      i(gkstr8), i(gkph8)

          endin
</CsInstruments>
<CsScore>
; create the function tables
f 1 0 32 9 1 0 0
f 2 0 64 9 1 0 0
f 3 0 128 9 1 0 0
f 4 0 256 9 1 0 0
f 5 0 512 9 1 0 0
f 6 0 1024 9 1 0 0
f 7 0 2048 9 1 0 0
f 8 0 4096 9 1 0 0
f 9 0 8192 9 1 0 0
; play instrument 1 for 1 hour
i 1 0 14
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
