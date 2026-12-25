<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-two-effect-buses.csd: Two Effects on an Array of Buses
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gabuss[]  init      2

          instr     1
aenv      expseg    0.001, 0.01, 1, p3, 0.001
asig      oscili    aenv*p4, p5
          outall    asig*3.6
gabuss[p6] =         asig*0.5 + gabuss[p6]
          if times:i() < 16 then  ; no new notes after 16 seconds
          schedule(1,0.1,0.3,rnd(0.1)*0dbfs,500+gauss(100),int(rnd(1.99)))
          endif
          endin

          instr     100
arev      reverb    gabuss[0], 3
          outall    arev*3.6
gabuss[0] =         0
          endin

          instr     101
adel      comb      gabuss[1], 4, 0.6
          outall    adel*3.6
gabuss[1] =         0
          endin
</CsInstruments>
<CsScore>
i 1   0 .5 .1 500 0
i 100 0 20
i 101 0 20
e
</CsScore>
</CsoundSynthesizer>
