<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-depletion.csd: Each Value Once
; Grant Chu Covell. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; DEPLETION.ORC
; ; GRANT CHU COVELL
; ; 15 MARCH 1999

          instr     1
; ; INITS
idur      =         p3
iseed     =         p4
          seed      iseed
iorigtbllen =         10
iftable   =         21
itablelen =         iorigtbllen
iindex    =         0

core:

; ; SELECT VALUE
iindex    unirand   ( itablelen )
iindex    =         int ( iindex )
ielement  table     iindex, iftable

; ; DEPLETE VALUE FROM TABLE
ioldindex =         iindex
loop:
ival      table     ioldindex + 1, iftable
          tableiw   ival, ioldindex, iftable
ioldindex =         ioldindex + 1

          if ioldindex < itablelen goto loop
itablelen =         itablelen - 1

; ; FOR TESTING
; ; iidxval1    =              0
; ; testtable:
; ;   ival1     table          iidxval1, iftable
; ;             print          iidxval1, ival1, iindex
; ;   iidxval1  =              iidxval1 + 1
; ;   if iidxval1 < itablelen  goto testtable

; ; THE TIMOUT LOOP
          timout    0, idur / iorigtbllen, again

          reinit    core

again:
kshape    linen     1, 0.1, idur / iorigtbllen, 0.1
a1        oscili    .854, ielement, 1
          outall    a1 * kshape

          rireturn

          endin
</CsInstruments>
<CsScore>
; DEPLETION.SCO
; GRANT CHU COVELL
; 15 MARCH 1999

f 1 0 8193 10 1
f 21 0 17 -2 400 410 420 430 440 450 460 470 480 490

i 1 0 20 2
</CsScore>
</CsoundSynthesizer>
