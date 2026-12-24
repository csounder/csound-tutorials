<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-week10_4.csd: Lesson 10: Read a Part, Slowly
; Keith Hamel. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

aindex    line      p6, 2, p7        ; READ FROM p6 TO p7 (BETWEEN 0 AND 1)
asig      table     aindex*32768, 1  ; READ TABLE 1 (WITH RAW VALUES)
          outall    asig             ; OUTPUT

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 -1 "hellorcb.aif" 0 4 0  ; GEN-01 STATEMENT (ACCESSES 2 SEC FILE "TSE-U")

;        st      dur

i 1 0 2 0 0 .1 .9
</CsScore>
</CsoundSynthesizer>
