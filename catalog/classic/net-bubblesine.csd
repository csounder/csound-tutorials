<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-bubblesine.csd: Bubbles from Noise in the Phase
; Damián Keller. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; orchestra
; BubbleSine.orc
; Damian Keller. June 1997.
; White noise controls phase through sine table. Bubble-like sound.

          instr     1
kamp      =         p4           ; AMPLITUDE
kfreq     =         p5           ; TIME PERIOD: RATE.
krise     =         .02          ; FREQUENCY RANGE.

kdamp     linseg    1, p3, 0

; INDEX.
aindex    phasor    kfreq * kdamp
aindex1   =         aindex * ftlen(2)

; CONTROL.
a1        tablei    aindex1, 2   ; f 2 IS A WHITE NOISE TABLE.
a2        =         a1 * (kamp * krise)

; SOUND.
a3        oscili    kamp, a2, 1  ; a2: PHASE THROUGH SINE FUNCTION.

          outall    a3/32768
          endin
</CsInstruments>
<CsScore>
; score
; BubbleSine.sco

f 1 0 513 10 1  ; SINE
f 2 0 513 21 1 1  ; WHITE NOISE

i 1 0 5 30000 .5
</CsScore>
</CsoundSynthesizer>
