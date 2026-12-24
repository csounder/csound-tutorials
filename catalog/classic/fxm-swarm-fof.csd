<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-swarm-fof.csd: Swarm
; Per Byrne Villez. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORSWARM.ORC
; CREATED  BY PER BYRNE VILLEZ   1997

          instr     1509

; FAST JITTER1 SIGNALS
k50       randi     .01, 1100, .8135                            ; FAST JITTER FOR fof a1 OSC
k60       randi     .01, 1202, .5111
k70       randi     .01, 1040, .6711

; SUM THE JITTERS AND MODULATE THE FUNDAMENTAL
kjitter   =         (k50 + k60 + k70) * p4

; SWAY SECONDARY FUNDS  TO CREATE THICKNER FOR a1

kfund1    linseg    50, p3*.5, 44, p3*.5, 50
kfund2    linseg    51, p3*.5, 60, p3*.5, 51                    ; DITTO FOR a2

; AMPLITUDE  ENVELOPES
kdur      linseg    1, p3*.02, 1, p3*.02, 1, p3*.96, 1          ; CHANGES SIZE OF kdur
kdec      linseg    1, p3*1, 1, p3*1, .5, p3*.96, 1             ; CHANGES SIZES OF kdec

kenv      linseg    .107, p3*.02, .107, p3*.02, .107, p3*.96, .107 ; AMPLITUDE ENVELOPE

kf1       =         kfund1+kjitter                              ; SUM a1 FUND WITH kjitter
kf2       =         kfund2+(kjitter*1.1)                        ; DITTO FOR a2

ktwist    linseg    1, p3*.4, 1.1, p3*.6, 1                     ; CHANGES FORMANT FREQUENCY
ktwist2   linseg    1.05, p3*.4, 1.14, p3*.6, 1.05              ; CHANGES FORMANT FREQUENCY

koct      linseg    0, p3*.9, 0, p3*.01, 2, p3*.09, 3           ; OCTIVIATION ENVELOPE

a1        fof       kenv, kf1, ktwist, koct, 0, .003, kdur, kdec, 75, 1, 19, p3, 0, 1
a2        fof       kenv, kf2, ktwist2, koct, 0, .003, kdur, kdec, 75, 2, 19, p3, 0, 1

          outs      a1, a2

          endin
</CsInstruments>
<CsScore>
; 1509.SCO

; CREATED  BY PER BYRNE VILLEZ   1997

f 1 0 65536 1 "eisenberg phrazett.aif" 0.01 0 0

f 2 0 65536 1 "eisenberg phrazett.aif" 0 0 0

f 19 0 1024 19 .5 .5 270 .5

; SCORE

;     START IDUR   IFQ

i 1509 0 20 149
</CsScore>
</CsoundSynthesizer>
