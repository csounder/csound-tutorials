<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week10_5.csd: Lesson 10: Transpose
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

itrans    =         cpspch(8.00)/cpspch(p5)  ; RATIO OF ORIG TO NEW PITCH
aindex    phasor    (.894/1.5)/(1.5*itrans)  ; READ ONCE IN TABLE DURATION
asig      table     aindex*32768, 1          ; READ TABLE 1
          outall    asig                     ; OUTPUT

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 -1 "hellorcb.aif" 0 4 0  ; GEN-01 STATEMENT (ACCESSES 2 SEC FILE "TSE-U")

;       st       dur     amp        pitch

i 1 0 2 0 7.00  ; C PLAYED FOR 2 SECONDS
</CsScore>
</CsoundSynthesizer>
