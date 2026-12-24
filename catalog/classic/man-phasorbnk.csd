<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-phasorbnk.csd: Ten Phasors in a Loop
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Generate a sinewave table.
giwave    ftgen     1, 0, 1024, 10, 1

; Instrument #1
          instr     1
; Generate 10 voices.
icnt      =         10
; Empty the output buffer.
asum      =         0
; Reset the loop index.
kindex    =         0

; This loop is executed every k-cycle.
loop:
; Generate non-harmonic partials.
kcps      =         (kindex+1)*100+30
; Get the phase for each voice.
aphas     phasorbnk kcps, kindex, icnt
; Read the wave from the table.
asig      table     aphas, giwave, 1
; Accumulate the audio output.
asum      =         asum + asig

; Increment the index.
kindex    =         kindex + 1

; Perform the loop until the index (kindex) reaches
; the counter value (icnt).
          if (kindex < icnt) kgoto loop

          outall    asum*.0916
          endin
</CsInstruments>
<CsScore>
; Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
