<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-kick2-stomper.csd: A Kick after Stomper, 140 BPM
; Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

p3        =         (p3 < .3 ? p3 :.3)  ; SET P3 TO THE LONGER OSC ENVELOPE TIME AND YOUÂ´LL SAVE TIME

; [SETTINGS FOR OSC1:]
idur1     =         .3                  ; DURATION
ifreqst1  =         200                 ; INITIAL FREQUENCY
ifreqnd1  =         70                  ; FINAL FREQUENCY
iampst1   =         1                   ; INITIAL AMPLITUDE MULTIP.
iampnd1   =         0                   ; FINAL AMPLITUDE MULTIP.
iampenv1  =         7.5858              ; AMPLITUDE ENVELOPE SHAPING FACTOR (.01 TO 100)
icpsenv1  =         .182                ; FREQUENCY ENVELOPE SHAPING FACTOR (.01 TO 100)
icurveshape1 =         .8318            ; WAVEFORM SHAPING FACTOR (.01 TO 100)

; [SETTINGS FOR OSC2:]
idur2     =         .003
ifreqst2  =         600
ifreqnd2  =         60
iampst2   =         1
iampnd2   =         0
iampenv2  =         7.9433
icpsenv2  =         1.9055
icurveshape2 =         1

; [OSC_1]
          timout    0, idur1, osc1
          kgoto skip1

; [Envelopes]
osc1:
kphase1   phasor    1/idur1
kamp1     pow       kphase1, iampenv1
kamp1     =         1 - kamp1
kcps1     pow       kphase1, icpsenv1
kcps1     =         (ifreqst1-ifreqnd1)*(1 - kcps1)+ifreqnd1

; [Oscillator]
kdrum1    oscili    kamp1, kcps1, 1

; [Variable Waveshaper]
          if kdrum1 < 0 goto neg1
kshaper1  pow       kdrum1, icurveshape1
          goto out1

neg1:
kshaper1  pow       -kdrum1, icurveshape1
kshaper1  =         (kshaper1 < 0 ? kshaper1 : -kshaper1)

out1:
ashaper1  upsamp    kshaper1
ashaper1  butterlp  ashaper1, 200
          outall    ashaper1*.488

; [OSC_2]
skip1:
          timout    0, idur2, osc2
          kgoto skip2

; [Envelopes]
osc2:
kphase2   phasor    1/idur2
kamp2     pow       kphase2, iampenv2
kamp2     =         1 - kamp2
kcps2     pow       kphase2, icpsenv2
kcps2     =         (ifreqst2-ifreqnd2)*(1 - kcps2)+ifreqnd2

; [Oscillator]
kdrum2    oscili    kamp2, kcps2, 1

; [Variable Waveshaper]
          if kdrum2 < 0 goto neg2
kshaper2  pow       kdrum2, icurveshape2
          goto out2

neg2:
kshaper2  pow       -kdrum2, icurveshape2
kshaper2  =         (kshaper2 < 0 ? kshaper2 : -kshaper2)

out2:
ashaper2  upsamp    kshaper2
          outall    ashaper2*.488

skip2:

          endin
</CsInstruments>
<CsScore>
; f1 0 8193 11 200 1 1 ; GEN11
f 1 0 8193 10 1  ; GEN10
; F1  0 256   7 0 128 1 0 -1 128 0  ; gen7

t 0 140
i 1 0 1
i 1 + .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .5
i 1 . .
i 1 . 1
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .
i 1 . .75
i 1 . .25
i 1 . .5
i 1 . .5
s
e
</CsScore>
</CsoundSynthesizer>
