<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-string.csd: A Voice inside a String
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig      soundin   "sp_hamlet.aif"
kfr       linseg    200, p3/2, 5000, p3/2, 100
ifdbgain  =         0.95
astres    streson   asig, kfr, ifdbgain

; The resonance can get quite loud.
; So we'll clip the signal at 30,000.
a1        clip      astres, 1, 30000
          outall    a1*.42
          endin
</CsInstruments>
<CsScore>
; streson.sco
; Written by Kevin Conder
; Play Instrument #1 for five seconds.
i 1 0 18
e
; streson.sco
</CsScore>
</CsoundSynthesizer>
