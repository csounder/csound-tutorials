<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mit-wave2.csd: Two Tables, Crossfaded
; Madanes. From The Csound Catalog: MIT, students of Barry Vercoe. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kamp1     expseg    1, 0.2, 256, (p3-0.2)/8, 1    ; TABLE LOOKUP OSCIL 1
kamp2     linen     p6/45, 0.5, p3, p3/4          ; TABLE LOOKUP OSCIL 2
aoscil1   oscil     kamp1, cpspch (p5), 3         ; TABLE WITH SINE WAVE IS #3
aoscil2   oscil     kamp2, cpspch (p5), 3
koscil3   oscil     kamp2/25, cpspch(p5) *400, 3  ; TIMBRE VIBRATO FOR 2 TAB
aout1     table     aoscil1, 1, 0, 0.5
aout2     table     aoscil2+ koscil3, 2, 0, 0.5
          outall    ((aout1* 2500) + (aout2*p6))/6068
          endin
</CsInstruments>
<CsScore>
f 1 0 513 13 1 1 0 0 0 3 4 -7 -4
f 2 0 513 13 1 1 4 3 -5 6
f 3 0 513 10 1
i 1 0 5 0 8.07 5000
e
</CsScore>
</CsoundSynthesizer>
