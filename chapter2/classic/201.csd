<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 201.csd: Reading a Soundfile from a Table
; Jon Christopher Nelson. From The Csound Book, chapter 2. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     201                      ; READING A SOUNDFILE USING TABLEI & GEN1
iskip     =         int(p5*sr)               ; STARTING SAMPLE
ilast     =         int(sr*p3*p6)+iskip      ; ENDING SAMPLE, WITH TRANSPOSITION
kenv      linseg    0, .05, p4, p3-.05, p4, .02, 0
aread     line      iskip, p3, ilast         ; A-RATE TABLE INDEX
;aread    line      ilast, p3, iskip         ; ILAST TO ISKIP: BACKWARDS!
asnd      tablei    aread, 1                 ; SCANS FTABLE 1
asig      =         asnd*kenv                ; IMPOSES ENVELOPE
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "speech1.aiff" 0 4 0 ; a speaking voice

; twenty copies pile up, each one faster than the last
; ins  strt  dur   amp   skip  speed
i 201  0     11    0.3   0     .25
i 201  .5    10.5  <     <     <
i 201  1     10    .     .     .
i 201  1.5   9.5   .     .     .
i 201  2     9     .     .     .
i 201  2.5   8.5   .     .     .
i 201  3     8     .     .     .
i 201  3.5   7.5   .     .     .
i 201  4     7     .     .     .
i 201  4.5   6.5   .     .     .
i 201  5     6     .     .     .
i 201  5.5   5.5   .     .     .
i 201  6     5     .     .     .
i 201  6.5   4.5   .     .     .
i 201  7     4     .     .     .
i 201  7.5   3.5   .     .     .
i 201  8     3     .     .     .
i 201  8.5   2.5   .     .     .
i 201  9     2     .     .     .
i 201  9.5   1.5   0.15  2     3.5
</CsScore>
</CsoundSynthesizer>
