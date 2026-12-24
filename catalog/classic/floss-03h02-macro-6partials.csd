<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-03h02-macro-6partials.csd: A Xylophone from One Macro
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 2^10, 10, 1

; define the macro

          instr     1  ; xylophone
; expand the macro with partial ratios that reflect those of a xylophone
; the fundemental frequency macro argument (the first argument
; is passed as p4 from the score
iamp      =         0.1
aenv      expseg    1, p3*(1/1), 0.001, 1, 0.001
a1        poscil    iamp*aenv, p4*1, gisine
aenv      expseg    1, p3*(1/3.932), 0.001, 1, 0.001
a2        poscil    iamp*aenv, p4*3.932, gisine
aenv      expseg    1, p3*(1/9.538), 0.001, 1, 0.001
a3        poscil    iamp*aenv, p4*9.538, gisine
aenv      expseg    1, p3*(1/16.688), 0.001, 1, 0.001
a4        poscil    iamp*aenv, p4*16.688, gisine
aenv      expseg    1, p3*(1/24.566), 0.001, 1, 0.001
a5        poscil    iamp*aenv, p4*24.566, gisine
aenv      expseg    1, p3*(1/31.147), 0.001, 1, 0.001
a6        poscil    iamp*aenv, p4*31.147, gisine
a7        sum       a1, a2, a3, a4, a5, a6
          outall    a7
          endin

          instr     2  ; vibraphone
iamp      =         0.1
aenv      expseg    1, p3*(1/1), 0.001, 1, 0.001
a1        poscil    iamp*aenv, p4*1, gisine
aenv      expseg    1, p3*(1/3.997), 0.001, 1, 0.001
a2        poscil    iamp*aenv, p4*3.997, gisine
aenv      expseg    1, p3*(1/9.469), 0.001, 1, 0.001
a3        poscil    iamp*aenv, p4*9.469, gisine
aenv      expseg    1, p3*(1/15.566), 0.001, 1, 0.001
a4        poscil    iamp*aenv, p4*15.566, gisine
aenv      expseg    1, p3*(1/20.863), 0.001, 1, 0.001
a5        poscil    iamp*aenv, p4*20.863, gisine
aenv      expseg    1, p3*(1/29.440), 0.001, 1, 0.001
a6        poscil    iamp*aenv, p4*29.440, gisine
a7        sum       a1, a2, a3, a4, a5, a6
          outall    a7
          endin
</CsInstruments>
<CsScore>
i 1 0 1 200
i 1 1 2 150
i 1 2 4 100
i 2 3 7 800
i 2 4 4 700
i 2 5 7 600
e
</CsScore>
</CsoundSynthesizer>
