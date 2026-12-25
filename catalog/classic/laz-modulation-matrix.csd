<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-modulation-matrix.csd: A Modulation Matrix
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gipar     ftgen     1, 0, 4, -2, 0.4, 0.6, 0.7, 0
gimod     ftgen     2, 0, 2, -2, 0, 0
giscal    ftgen     3, 0, 8, -2, 0.1, 0.5, 0.2, 0.5, 0.1, 0.3, 0, 0
gires     ftgen     4, 0, 4, 2, 0

          instr     1
k1        oscili    p4, p5        ; the two low frequency oscillators
          tablew    k1, p6, gimod
          endin

          instr     2
kenv      linen     p4, 0.01, p3, 0.1
k1        table     p6, gires
a1        oscili    k1*kenv, p5
          outall    a1*2.8
          if times:i() < 24 then  ; no new notes after 24 seconds
          schedule(2,0.5,1.5,rnd(0.1)*0dbfs,500+gauss(400),int(rnd(2.99)))
          endif
          endin

          instr     10
kupdt     init      1
          modmatrix gires, gimod, gipar, giscal, 2, 3, kupdt
kupdt     =         0
          endin
</CsInstruments>
<CsScore>
i 1  0 26  1  .93  0
i 1  0 26  1  2.05 1
i 2  0 1.5 .1 500  0
i 10 0 26
e
</CsScore>
</CsoundSynthesizer>
