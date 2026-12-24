<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-jspluck.csd: Jaffe and Smith by Hand
; Damián Keller. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ORCHESTRA
; EXAMPLE 2: JAFFE-SMITH ALGORITHM.
; DAMIAN KELLER. MAY 1997.
; KARPLUS-STRONG IMPLEMENTED WITH A TABLE LOOKUP PROCEDURE.
; A TABLE IS READ AND WRITTEN UNTIL THE INSTRUMENT STOPS.
; PITCH AND DECAY CONTROLLED INDEPENDENTLY. ALLPASS FILTER.

          instr     1

; INITIALIZATION.
ilength   =         40                  ; LENGTH OF DELAY LINE: PITCH.
adecay    =         .3                  ; COEFICIENT OF ALLPASS FILTER: DECAY. (.9 TO .01)
; SMALL VALUES FOR LONGER DECAY.

; INDEXING.
aindex0   phasor    ilength
aindex    =         aindex0 * ftlen(1)  ; INDEX TO READ TABLE.
a1        tablei    (aindex), 1         ; PREVIOUS SAMPLE.

aindex1   =         aindex + 1
a2        tablei    (aindex1), 1        ; PRESENT SAMPLE.

; ALLPASS FILTER.
a3        =         (adecay * a1 + a2)  ; ALLPASS FILTER, ADECAY CONTROLS DECAY.
a4        =         a3 - (adecay * a3)

; WRITING TABLE: FT1 WRITTEN TO FT1, GUARD POINT MODE.
          tablew    a4, aindex, 1, 0, 0, 2

          outall    a4/32768
          endin
</CsInstruments>
<CsScore>
; SCORE
; A table is initialized to random values.

;    length  Gen21 white noise   amplitude
f 1 0 513 -21 1 32000

; inst   st  duration
i 1 0 10
</CsScore>
</CsoundSynthesizer>
