<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-three-taps.csd: Three Echoes that Wander
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Cap.12.2_multitap

          instr     1

a1        diskin2   "guitar.wav", 1, 0, 1

itime     =         .2
igain     =         .5
itime2    =         .4
igain2    =         .5
itime3    =         .6
igain3    =         .5

amtap     multitap  a1, itime, igain, itime2, igain2, itime3, igain3

kpan      randomi   0, 1, 1                   ; random pan
aL, aR    pan2      amtap, kpan

          outs      (a1+aL)*.82, (a1+aR)*.82  ; segnale originale+ritardi

          endin
</CsInstruments>
<CsScore>
i 1 0 20
</CsScore>
</CsoundSynthesizer>
