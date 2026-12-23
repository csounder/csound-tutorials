<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1509b.csd: An Analog Choir
; Per Byrne Villez. From The Csound Book, chapter 15. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; CREATED  BY PER BYRNE VILLEZ   1997  HBYRNE@PAVILION.CO.UK

          instr     1509

; FAST JITTER1 SIGNALS
k50       randi     .03, 110, .8135           ; FAST JITTER FOR fof a1 OSC
k60       randi     .03, 122, .5111
k70       randi     .03, 104, .6711

; SUM THE JITTERS AND MODULATE THE FUNDAMENTAL
kjitter   =         (k50 + k60 + k70) * p4

; SWAY SECONDARY FUNDS  TO CREATE THICKNER FOR a1

kfund1    linseg    50, p3*.5, 49, p3*.5, 50
kfund2    linseg    51, p3*.5, 53, p3*.5, 51  ; DITTO FOR a2

; AMPLITUDE  ENVELOPES
kdur      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, 1 ; CHANGES SIZE OF kdur
kdec      linseg    1, p3*.02, 1, p3*.02, .5, p3*.96, 1 ; CHANGES SIZES OF kdec

kenv      =         .5                        ; AMPLITUDE ENVELOPE

kf1       =         kfund1+kjitter            ; SUM a1 FUND WITH kjitter
kf2       =         kfund2+(kjitter*1.1)      ; DITTO FOR a2

ktwist    linseg    1, p3*.4, 1.1, p3*.6, 1   ; CHANGES FORMANT FREQUENCY
ktwist2   linseg    1.05, p3*.4, 1.14, p3*.6, 1.05 ; CHANGES FORMANT FREQUENCY

koct      linseg    0, p3*.9, 0, p3*.01, 2, p3*.09, 3 ; OCTIVIATION ENVELOPE

a1        fof       kenv, kf1, ktwist, koct, 0, .003, kdur, kdec, 75, 1, 19, p3, 0, 1
a2        fof       kenv, kf2, ktwist2, koct, 0, .003, kdur, kdec, 75, 2, 19, p3, 0, 1

          outch     1, a1, 2, a2

          endin
</CsInstruments>
<CsScore>
f1   0  32768 1 "analog.aif" 0 0 0    ; one cycle of an analog synthesizer
f2   0  32768 1 "analog.aif" .001 0 0 ; the same sample from a different starting point
f19  0  1024  19 .5 .5 270 .5         ; the rise and decay of a grain

; ins   strt  dur  freq
i 1509  0     20   149
</CsScore>
</CsoundSynthesizer>
