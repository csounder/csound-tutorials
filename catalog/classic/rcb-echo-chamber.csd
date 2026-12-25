<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-echo-chamber.csd: From Echo to Tone
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     135
idur      =         p3
iamp      =         p4
igain     =         p5
iloopt    =         p6
kenv      linen     iamp, .01, idur, .01
ain       diskin    "perotin.aif", 1
ain       =         ain*32768
acomb     comb      ain*kenv, igain, iloopt, 0
          outall    (ain+acomb)/46152
          endin
</CsInstruments>
<CsScore>
;  ins st    dur   amp gain looptime resonant frq

i 135 0 5 .2 9 .05  ; 1/.5 = 2 Hz

i 135 5 5 .03 5 .025  ; 1/.25 = 4 Hz

i 135 10 5 .08 5 .0125  ; 1/.125 = 8 Hz

i 135 15 5 .2 2 .00625  ; 1/.0625 = 16 Hz

i 135 20 5 .2 2 .003125  ; 1/.03125 = 32 Hz

i 135 25 5 .2 2 .0015625  ; 1/.015625 = 64 Hz

i 135 30 5 .04 2 .0001  ; 1/.001 = 1000Hz
</CsScore>
</CsoundSynthesizer>
