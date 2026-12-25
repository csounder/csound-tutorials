<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-graphic-equalizer.csd: Graphic Equalizer
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; the gain of each of the eight bands, from low to high
giFlat    ftgen     1, 0, 8, -2, 1, 1, 1, 1, 1, 1, 1, 1
giPhone   ftgen     2, 0, 8, -2, .05, .05, .3, 2, 3, 1, .05, .05
giSmile   ftgen     3, 0, 8, -2, 4, 3, 1, .3, .2, .5, 2, 4

          opcode    Equaliser, a, akkkio
asig, kmin, kmax, kQ, ifn, icnt xin
iend      =         ftlen(ifn)
          if icnt < iend-1 then
asig      Equaliser asig, kmin, kmax, kQ, ifn, icnt+1
          endif
kf        =         kmin*(kmax/kmin)^(icnt/(iend-1))
          xout      eqfil(asig, kf, kf/kQ, table:k(icnt, ifn))
          endop

          instr     1
aL, aR    diskin2   "808loop.wav", 1, 0, 1
asig      =         (aL+aR)*.5
aeq       Equaliser asig, 60, 12000, 1.5, p4
          outall    (linenr:a(aeq, .01, .05, .01)*.5)*.39
          endin
</CsInstruments>
<CsScore>
i 1 0   4.8 1
i 1 4.8 4.8 2
i 1 9.6 4.8 3
e
</CsScore>
</CsoundSynthesizer>
