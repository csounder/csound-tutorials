<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mikelson-vco.csd: The vco Opcode
; Hans Mikelson. From The Csound Catalog: Mikelson Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; VCO
          instr     10

idur      =         p3          ; DURATION
iamp      =         p4          ; AMPLITUDE
ifqc      =         cpspch(p5)  ; FREQUENCY
iwave     =         p6          ; SELECTED WAVE FORM 1=Saw, 2=Square/PWM, 3=Tri/Saw-Ramp-Mod
isine     =         1
imaxd     =         1/ifqc*2    ; ALLOWS PITCH BEND DOWN OF TWO OCTAVES

kpw1      oscil     .25, ifqc/200, 1
kpw       =         kpw1 + .5

asig      vco       iamp, ifqc, iwave, kpw, 1, imaxd

          outs      asig, asig  ; OUPUT AND AMPLIFICATION

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

;    Sta Dur Amp  Pitch Wave
i 10 0   2   .214 5.00  1
i 10 +   .   .    .     2
i 10 .   .   .    .     3

i 10 . 2 .214 7.00 1
i 10 . . .    .    2
i 10 . . .    .    3

i 10 . 2 .214 9.00 1
i 10 . . .    .    2
i 10 . . .    .    3

i 10 . 2 .214 11.00 1
i 10 . . .    .     2
i 10 . . .    .     3
</CsScore>
</CsoundSynthesizer>
