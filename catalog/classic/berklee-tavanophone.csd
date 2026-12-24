<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-tavanophone.csd: Tavanophone
; Tavano. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; DTMF.ORC

          instr     1
a1        oscil     .305, p4, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; DTMF.SCO
f 1 0 4096 10 1  ; USE GEN10 TO COMPUTE A SINE WAVE

; instrument start duration freq
i 1          0     4        350  ; DIAL TONE
i 1          0     4        440
i 1          4.5   0.25     697  ; 2
i 1          4.5   0.25     1336
i 1          5     0.25     770  ; 4
i 1          5     0.25     1209
i 1          5.5   0.25     852  ; 7
i 1          5.5   0.25     1209
i 1          6     0.25     852  ; 7
i 1          6     0.25     1209
i 1          6.5   0.25     852  ; 7
i 1          6.5   0.25     1209
i 1          7     0.25     697  ; 1
i 1          7     0.25     1209
i 1          7.5   0.25     770  ; 5
i 1          7.5   0.25     1336
i 1          8.5   2        440  ; RING
i 1          8.5   2        480
i 1          13.5  2        440  ; RING
i 1          13.5  2        480

e  ; INDICATES THE END OF THE SCORE
</CsScore>
</CsoundSynthesizer>
