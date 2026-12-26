<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-hrtf-cabbage.csd: Azimuth and Elevation
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
kAz       init      0                                      ; Az
kElev     init      0                                      ; Elevation
ktype     init      2                                      ; Type, 1 to 2: hrtfmove | hrtfmove2
kL_R_In   init      0                                      ; L R in, 0 to 1
koverlap  init      3                                      ; Overlap, 1 to 7: 1 | 2 | 4 | 8 | 16 | 32 | 64
kradius   init      9                                      ; Radius, 1 to 30

kTestSound init      1                                     ; Test sound
          if kTestSound=1 then                             ; generate a test sound...
aL        pinkish   0.3                                    ; generate some pink noise
koct      rspline   8, 12, 0.3, 1                          ; randomly moving pitch (oct format)
aL        reson     aL, cpsoct(koct), cpsoct(koct)*0.2, 1  ; reson filter it
aR        =         aL                                     ; right channel same as the left
          else
aL        diskin2   "fox.wav", 1, 0, 1                     ; the live input
aR        =         aL
          endif

asrc      ntrpol    aL, aR, kL_R_In
kporttime linseg    0, 0.001, 0.02                         ; PORTAMENTO TIME RISES UP QUICKLY FROM ZERO TO A HELD VALUE
; kAz  portk  kAz,kporttime  ;SMOOTH RT CHANGES OF AZIMUTH
; kElev  portk  kElev,kporttime  ;SMOOTH RT CHANGES OF ELEVATION
kswitch   changed   koverlap, kradius                      ; IF 'OVERLAP' OR 'RADIUS' CHANGE, GENERATE A TRIGGER
          if kswitch==1 then                               ; IF A CHANGE TRIGGER HAS BEEN GENERATED...
          reinit    update                                 ; REINITIALISE FROM LABEL 'update'
          endif                                            ; END OF CONDITIONAL BRANCH
update:                                                    ; A LABEL. REINITIALISATION BEGINS FROM HERE
ioverlap  =         2 ^ (i(koverlap) - 1)                  ; DERIVE OVERLAP VALUE (1,2,4,8 etc.) FROM COMBOBOX INDEX VALUES (1,2,3,4 etc.)
          if ktype==1 then                                 ; IF 'hrtfmove' SELECTED USING COMBOBOX...
aleft, aright hrtfmove  asrc, kAz, kElev, "hrtf-44100-left.dat", "hrtf-44100-right.dat", ioverlap, i(kradius) ; , isr] ;APPLY hrtfmove2 OPCODE TO AUDIO SOURCE FROM INSTR 1
          else                                             ; IF 'hrtfmove2' SELECTED USING COMBOBOX...
aleft, aright hrtfmove2 asrc, kAz, kElev, "hrtf-44100-left.dat", "hrtf-44100-right.dat", ioverlap, i(kradius) ; , isr] ;APPLY hrtfmove2 OPCODE TO AUDIO SOURCE FROM INSTR 1
          endif                                            ; END OF CONDITIONAL BRANCH
          rireturn
          outs      aleft*15, aright*15                    ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
