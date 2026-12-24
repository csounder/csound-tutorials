<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week3_1.csd: Lesson 3: Vibrato
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ivar      =         10000          ; ivar SET TO 10000
icps      =         cpspch(p5)     ; icps SET TO CPS VALUE OF PITCH
ivib      =         icps*.01       ; ivib (VIBRATO SPEED) IS SET TO 1/100 OF CPS
kenv      linseg    1, p3, 0       ; RAMP FROM 1 TO 0 IN DURATION p3
kenv      =         kenv*ivar      ; SCALE THE AMPLITUDE OF THE ENVELOPE
asig      oscil     kenv, icps, 1  ; SINE WAVE OSCILATOR
          outall    asig/11703     ; OUTPUT

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1  ; FUNCTION TABLE (GEN 10) TO GENERATE A SIMPLE SINE WAVE

;       st      dur     --      pitch

i 1 0 2 0 8.00  ; MIDDLE C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
