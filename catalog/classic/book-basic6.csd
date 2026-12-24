<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-basic6.csd: Flute with a Chiff
; Richard Dobson. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; basic6.orc
; add chiff on tongued notes

          instr     1
idur      =         abs(p3)
kpch      =         p5
ipramp    =         0.01
i1        =         -1                            ; PHASE FOR TIED NOTE
iamp      =         p4                            ; TIED NOTE STARTS AT SCORE AMP
iendamp   =         p7                            ; SLUR TO AMP OF NEXT NOTE
; ENVELOPE CONTROL
istartlen =         0.05
iendlen   =         0.05
achiff    =         0                             ; INIT CHIFF
ir        tival
          tigoto    start
i1        =         0                             ; FIRST NOTE, RESET PHASE
iamp      =         0                             ; SET START AMP
; TIGHTEN ATTACK IF FIRST NOTE
istartlen =         0.01
          if p3 < 0 igoto start                   ; HELD NOTE, MUST BE A SECOND ONE TO SLUR TO
iendamp   =         0                             ; AND END AMP TO ZERO
start:
iadjust   =         istartlen + iendlen
          if idur >= iadjust igoto doamp          ; LONG NOTE, WE'RE SAFE ; ADJUST FOR SHORT NOTES:
istartlen =         idur/2 - 0.0005               ; DON'T WANT ZERO TIMESPAN
iendlen   =         istartlen
iadjust   =         idur - 0.001                  ; ENSURE ilen != 0 FOR LINSEG
doamp:
ilen      =         idur - iadjust
amp       linseg    iamp, istartlen, p4, ilen, p4, iendlen, iendamp

; ADD CHIFF ON FIRST NOTE
          if ir==1 goto slur                      ; arate JUMP
ichiff    =         p4/10                         ; MATCH CHIFF TO VOLUME OF NOTE
ifac1     =         1
ifac2     =         1./60.                        ; (AVOID DIVISION AT AUDIO RATES)
          if p5 > 555 igoto chiff                 ; HIGH FUNDAMENTAL c# ifac2 = ifac2 * 15 ;MORE PITCH ON LOWER NOTES
          igoto chiff1
chiff:
ifac1     =         5.0
chiff1:
aramp     linseg    0, 0.005, ichiff, 0.01, ichiff*0.5, 0.05, 0, 0, 0 ; CHIFF SHAPE
anoise    rand      aramp
; 2 FILTERS FOR FIXED HF CHIFF
achiff1   reson     anoise, 2000, 500, 1, 1
achiff2   reson     anoise*0.5, 4000, 1000, 1, 1
; ONE FILTER FOR PITCHED CHIFF
achiff3   reson     anoise, p5*2, 10, 0, 1        ; SUPPRESS AUTO RESCALE
achiff    =         (achiff1 + achiff2)*ifac1 + achiff3*ifac2

slur:
; SKIP PITCH RAMP GENERATION IF NOT NEEDED
          if ir==0 || p6==p5 kgoto slur1
kpchramp  linseg    p6, ipramp, p5, idur-ipramp, p5
kpch      =         kpchramp

slur1:
; p9 SETS PEAK OF EXPRESSION POINT
aslur     linseg    0, idur*0.5, p9, idur*0.5, 0  ; EXPRESSION ENVELOPE
aamp      =         amp + aslur
aflute    oscili    aamp, kpch, 1, i1
asig1     butterlp  aflute, 1000                  ; ,1 ; TRIM PARTIALS OF HIGH NOTES
; BUG WITH BALANCE: MODULATION ARTEFACTS!
; asig balance asig1,aflute,1,1  ; NOT QUITE CLEAN ENOUGH YET
          outall    asig1*1.6 + achiff*0.25
; out  asig + achiff*0.25
          endin
</CsInstruments>
<CsScore>
; basic6.sco
; richer timbre, extra tongued notes

f 1 0 1024 10 1 0.75 0.1 0.01 0.01 0.001

i 1 0    1     .305  333 333 0   0   .305
i 1 1    -0.7  .0305 523 523 np4 0   .183
i 1 1.7  -0.09 .244  500 pp5 np4 pp4 .153
i 1 1.79 -0.09 .275  475 pp5 np4 pp4 .168
i 1 1.88 0.09  .305  452 pp5 0   pp4 .183
i 1 1.97 -1    .366  417 417 np4 0   .305
i 1 2.97 1     .183  465 pp5 0   pp4 .183
e
</CsScore>
</CsoundSynthesizer>
