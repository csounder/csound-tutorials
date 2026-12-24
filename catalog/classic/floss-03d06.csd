<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03d06.csd: Record a Movement, Play It Back
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by joachim heintz

giFt      ftgen     0, 0, -5*kr, 2, 0              ; size for 5 seconds of recording
giWave    ftgen     0, 0, 2^10, 10, 1, .5, .3, .1  ; waveform for oscillator
          seed      0

          instr     1                              ; recording of a random frequency movement for 5 seconds, and playing it
kFreq     randomi   400, 1000, 1                   ; random frequency
aSnd      poscil    .2, kFreq, giWave              ; play it
          outs      aSnd*4.2, aSnd*4.2
; ;record the k-signal
; create a writing pointer in the table, moving in 5 seconds from index 0 to the end
kindx     linseg    0, 5, ftlen(giFt)
; write the k-signal
          tablew    kFreq, kindx, giFt
          endin

          instr     2                              ; read the values of the table and play it again
; ;read the k-signal
; create a reading pointer in the table, moving in 5 seconds from index 0 to the end
kindx     linseg    0, 5, ftlen(giFt)
; read the k-signal
kFreq     table     kindx, giFt
aSnd      oscil3    .2, kFreq, giWave              ; play it
          outs      aSnd*4.2, aSnd*4.2
          endin
</CsInstruments>
<CsScore>
i 1 0 5
i 2 6 5
</CsScore>
</CsoundSynthesizer>
