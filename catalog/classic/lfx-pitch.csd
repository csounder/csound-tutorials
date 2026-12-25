<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-pitch.csd: LiveFX 2: Pitch Shifter
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaPitchShiftL init      0
gaPitchShiftR init      0

; PitchShifter by Victor Lazzarini
          opcode    PitchShifter, a, akkki
          setksmps  1                     ; kr=sr
asig, kpitch, kfdb, kdel, iwin xin
kdelrate  =         (kpitch-1)/kdel
avdel     phasor    -kdelrate             ; 1 to 0
avdel2    phasor    -kdelrate, 0.5        ; 1/2 buffer offset
afade     tablei    avdel, iwin, 1, 0, 1  ; crossfade windows
afade2    tablei    avdel2, iwin, 1, 0, 1
adump     delayr    1
atap1     deltapi   avdel*kdel            ; variable delay taps
atap2     deltapi   avdel2*kdel
amix      =         atap1*afade + atap2*afade2 ; fade in/out the delay taps
          delayw    asig+amix*kfdb        ; in+feedback signals
          xout      amix
          endop

          instr     LiveFX1
kPitchShiftLvl init      0.76             ; Pitch shift, 0 to 1
kInputGainKnob init      1                ; Input gain, 0 to 1

; audio input
aL        diskin2   "fox.wav", 1, 0, 1    ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaPitchShiftL, aL*kPitchShiftLvl
          vincr     gaPitchShiftR, aR*kPitchShiftLvl
          endin

          instr     PitchShift            ; from Lazzarini
kPitchShiftModL init      1               ; Pitch shift change left, 0.25 to 4
kPitchShiftModR init      1               ; Pitch shift change right, 0.25 to 4
kDryWetKnob init      0.9                 ; Dry/wet, 0 to 1

k1, ka    ptrack    gaPitchShiftL, 1024
k2, kb    ptrack    gaPitchShiftR, 1024

          if k1 < 100 then
k1        =         100
          endif
k1        =         1/(k1*0.5)
k1        port      k1, 0.01, 1/6
kModL     =         kPitchShiftModL
          if k2 < 100 then
k2        =         100
          endif
k2        =         1/(k2*0.5)
k2        port      k2, 0.01, 1/6
kModR     =         kPitchShiftModR

aL        PitchShifter gaPitchShiftL, kModL, 0, k1, 3
aR        PitchShifter gaPitchShiftR, kModR, 0, k1, 3

kDryWet   =         kDryWetKnob
amixL     ntrpol    gaPitchShiftL, aL, kDryWet
amixR     ntrpol    gaPitchShiftR, aR, kDryWet
          outs      amixL, amixR

          clear     gaPitchShiftL, gaPitchShiftR

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
f 3 0 2048 20 3
i "LiveFX1"    0 24
i "PitchShift" 0 24
e
</CsScore>
</CsoundSynthesizer>
