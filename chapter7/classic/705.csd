<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 705.csd: A Flute for Debussy
; Richard W. Dobson. From The Csound Book, chapter 7. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     705                      ; A FLUTE WITH LEGATO, VIBRATO AND CHIFF
idur      =         abs(p3)                  ; MAIN INIT BLOCK
ipch1     =         cpspch(p6)
ipch2     =         cpspch(p5)
kpch      =         ipch2
iport     =         0.02                     ; TIGHT PITCH
iatt      =         0.02                     ; AND AMPLITUDE RAMPS
idec      =         p10                      ; GET DECAY FROM SCORE
irise     =         idur*p9                  ; SET SWELL PEAK POSITION
idovib    =         1                        ; ASSUME WE USE VIBRATO
icut      =         (p5 > 9.01 ? 4000 : 2500) ; TRIM HIGHEST PARTIALS
iamp      =         p4                       ; ASSUME A TIED NOTE: START AT SCORE AMP
i1        =         -1                       ; PHASE FOR TIED NOTE
ir        tival                              ; TIED NOTE? CONDITIONAL INIT BLOCK
          tigoto    tie
i1        =         0                        ; FIRST NOTE, RESET PHASE
iamp      =         0                        ; SET START AMP
iatt      =         0.08                     ; STRETCH ATTACK IF FIRST NOTE
tie:
iadjust   =         iatt+idec                ; LONG NOTE, WE'RE SAFE
if idur >= iadjust igoto doamp               ; ADJUST RAMP DURATIONS FOR
iatt      =         (idur/2)-0.005           ; ... SHORT NOTES, 10 MSEC LIMIT
idec      =         iatt                     ; CAN'T HAVE ZERO TIMESPAN
iadjust   =         idur-0.01                ; (ENSURE ilen != 0 FOR LINSEG)
idovib    =         0                        ; NO VIBRATO ON SHORT NOTES
iport     =         0.005                    ; EVEN TIGHTER PITCH RAMP
doamp:
ilen      =         idur-iadjust             ; MAKE AMPLITUDE RAMP
amp       linseg    iamp, iatt, p4, ilen, p4, idec, p7
                                             ; ADD CHIFF ON FIRST NOTE
if ir == 1 goto pitch                        ; NO CHIFF ON TIED NOTES
ichiff    =         p4/10                    ; MATCH CHIFF TO VOLUME OF NOTE
ifac1     =         (p5 > 9.01 ? 3.0 : 1.)   ; BALANCE CHIFFS WITH REGISTER
ifac2     =         (p5 > 9.01 ? 0.1 : 0.2)
aramp     linseg    0, 0.005, ichiff, 0.02, ichiff*0.5, 0.05, 0, 0, 0
anoise    rand      aramp
achiff1   reson     anoise, 3000, 500, 1, 1  ; 2 FILTERS FOR FIXED HF CHIFF,
achiff2   reson     anoise, 6000, 1000, 1, 1 ; ... WITH RESCALING
achiff3   reson     anoise, ipch2*2, 20, 0, 1 ; ONE FILTER FOR PITCHED CHIFF
achiff    =         (achiff1+achiff2)*ifac1+(achiff3*ifac2)
pitch:                                       ; MAKE PITCH RAMP
if ir == 0 || p6 == p5 kgoto expr            ; SKIP PITCH RAMP IF 1ST NOTE OR TIE
kpramp    linseg    ipch1, iport, ipch2, idur-iport, ipch2
kpch      =         kpramp
expr:                                        ; MAKE EXPRESSION ENVELOPE
; p8 SETS PEAK OF EXPRESSION, p9 MOVES IT. IF p9 IS 0 (ILLEGAL FOR LINSEG)
irise     =         (p9 > 0. ? irise : iatt) ; SET MAXIMUM ACCENT SHAPE
ifall     =         idur-irise
; MAKE SURE A NEG p8 DOES NOT TAKE AMP BELOW ZERO
p8        =         ((p8+p4) > 0. ? p8 : -p4)
aslur     linseg    0, irise, p8, ifall, 0
if idovib == 0 goto play                     ; SKIP VIBRATO IF SHORT NOTE
avib      oscili    0.5, 4.5, 2, 0.25        ; MED SPEED, ASSUME SINE f2
avib      =         avib+0.5
aslur     =         aslur*avib
play:                                        ; MAKE THE NOTE
aamp      =         amp+aslur
aflute    oscili    aamp, kpch, 1, i1        ; TRIM PARTIALS OF HIGH
asig      butterlp  aflute, icut, 1          ; ... NOTES, NO REINIT
          outall    asig+achiff*0.25         ; FINAL SCALING OF CHIFF
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1 0.95 0.1 0.01 0.01 0.001 ; a flute-like wave
f2   0  1024  10 1                          ; the vibrato, a sine

t 0 40 3 40 3 30

; measure 1
; ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  0     -0.75   0.3   9.10   9.10     np4      0.6    0.5   0.05
i 705  +     -0.125  0.15  9.09   pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.11   pp5      0        0.03
i 705  +     -0.75   0.3   9.08   9.08     np4      0.6    0.8
i 705  +     -0.125  0.15  9.07   pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.09   pp5      0        0.03
i 705  +     -0.25   0.24  9.06   9.06     np4      0.3    0.35
i 705  +     -0.25   0.21  9.05   pp5      np4      0.015  0
i 705  +     -0.25   0.18  9.04   pp5      np4      0.03   0.4
i 705  +     0.25    0.12  9.01   pp5      0        0.06   0.7

; measure 2
; ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  +     -0.75   0.45  9.10   9.10     np4      -0.45  0.65
i 705  +     -0.125  0.15  10.00  pp5      np4      0.03   0.5
i 705  +     0.125   0.15  9.11   pp5      0        0.03   0

; delayed vibrato on the last note, and a long final decay
; ins  strt  dur     amp   pch    prevpch  nextamp  swell  peak  decay
i 705  +     -0.5    0.24  9.10   9.10     np4      0
i 705  +     1.5     0.24  9.10   pp5      np4      0.3    0.2   0.5
</CsScore>
</CsoundSynthesizer>
