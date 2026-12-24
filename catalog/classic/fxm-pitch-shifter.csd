<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-pitch-shifter.csd: A Pitch Shifter from Two Delays
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    PitchShifter, a, akkki
          setksmps  1                           ; kr=sr
asig, kpitch, kfdb, kdel, iwin xin
kdelrate  =         (kpitch-1)/kdel
avdel     phasor    -kdelrate                   ; 1 to 0
avdel2    phasor    -kdelrate, 0.5              ; 1/2 buffer offset
afade     tablei    avdel, iwin, 1, 0, 1        ; crossfade windows
afade2    tablei    avdel2, iwin, 1, 0, 1
adump     delayr    1
atap1     deltapi   avdel*kdel                  ; variable delay taps
atap2     deltapi   avdel2*kdel
amix      =         atap1*afade + atap2*afade2  ; fade in/out the delay taps
          delayw    asig+amix*kfdb              ; in+feedback signals
          xout      amix
          endop

          instr     1
a1        diskin2   "fox.wav", 1, 0, 1          ; the live input
k1, ka    ptrack    a1, 1024
          if k1 < 100 then
k1        =         100
          endif
k1        =         1/(k1*0.5)
k1        port      k1, 0.01, 1/6
a2        PitchShifter a1, 1.5, 0, k1, 3

          outs      a2*.85, a1*.85

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 3 0 2048 20 3
i 1 0 15
</CsScore>
</CsoundSynthesizer>
