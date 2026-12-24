<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-rndsample.csd: A Sample Read by a Drunkard
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                       ; '2D' random Sample indexer
          setksmps  1

ilevl     =         p4*1.6                  ; Level
iratex    =         p5                      ; X rate
iratey    =         p6                      ; Y rate

iseed     =         rnd(1)                  ; Generate random seed value
krndx     randi     .5, iratex              ; X random index
krndy     randi     .5, iratey              ; Y random index
ax        table3    .5 + krndx, 1, 1, 0, 1  ; X indexing
ay        table3    .5 + krndy, 2, 1, 0, 1  ; Y indexing
          outall    ax*ay*ilevl             ; Output

          endin
</CsInstruments>
<CsScore>
f 1 0 262144 1 "perotin.aif" 0 4 0  ; X Sample1
f 2 0 262144 1 "stoneflute.aif" 0 4 0  ; Y Sample1

;   Strt Leng Levl RateX RateY
i 1 0.00 8.00 1.00 0.75  1.11
e
</CsScore>
</CsoundSynthesizer>
