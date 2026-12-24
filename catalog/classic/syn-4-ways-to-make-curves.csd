<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-4-ways-to-make-curves.csd: Four Ways to Climb
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Test of pitch scaling

          instr     1

; a ramp for linear control
kramp     line      0, p3, 1

kfrqmin   init      60
kfrqmax   init      960

; for linear rise
kfrq      =         ( kfrqmax - kfrqmin ) * kramp + kfrqmin

; play a linear ramp ( not adjusted for pitch )
asig      oscil     1, kfrq, 1

; declick env
aampenv   linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0

asigout   =         asig * aampenv * .61

          outall    asigout

          endin

          instr     2

; a ramp for linear control
kramp     expon     0.001, p3, 1

kfrqmin   init      60
kfrqmax   init      960

; for linear rise up the exponential ramp
kfrq      =         ( kfrqmax - kfrqmin ) * kramp + kfrqmin

; play a linear ramp ( not adjusted for pitch )
asig      oscil     1, kfrq, 1

; declick env
aampenv   linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0

asigout   =         asig * aampenv * .61

          outall    asigout

          endin

          instr     3

; a ramp for linear control
kramp     line      0, p3, 1

kfrqmin   init      60
kfrqmax   init      960

; pitch scaled rise up the linear ramp

; kramp
; formula is: ( max/min ) X min

kfrq      =         ( ( kfrqmax / kfrqmin ) ^ kramp ) * kfrqmin

; printks "kfrq at 0.5 is:  %5.0f \\n", 0.1, kfrq

; play a linear ramp ( not adjusted for pitch )
asig      oscil     1, kfrq, 1

; declick env
aampenv   linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0

asigout   =         asig * aampenv * .458

          outall    asigout

          endin

          instr     4

; a ramp for expon control
kramp     expon     0.001, p3, 1

kfrqmin   init      60
kfrqmax   init      960

; pitch scaled rise up the exponential ramp

; kramp
; formula is: ( max/min ) X min

kfrq      =         ( ( kfrqmax / kfrqmin ) ^ kramp ) * kfrqmin

; printks "kfrq at 0.5 is:  %5.0f \\n", 0.1, kfrq

; play a linear ramp ( not adjusted for pitch )
asig      oscil     1, kfrq, 1

; declick env
aampenv   linseg    0, 0.01, 1, p3-0.02, 1, 0.01, 0

asigout   =         asig * aampenv * .458

          outall    asigout

          endin
</CsInstruments>
<CsScore>
; an additive wave
f 1 0 4096 10 1 0.9 0.8 0.1 0.7 0.6 0.1 0.5 0.4 0.1 0.3 0.2 0.1

; play for 4 sec
i 1 0  4
i 2 5  4
i 3 10 4
i 4 15 4

e
</CsScore>
</CsoundSynthesizer>
