<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-six-operator-piano.csd: Electric Piano, Six Operators
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Operator, a, akkiiii
afm, kamp, kfc, iatt, idec, isus, irel xin
afm       /=        (2*3.1415927)
acar      =         tablei:a(phasor:a(kfc)+afm, -1, 1, 0, 1)*kamp
          xout      acar*mxadsr:a(iatt, idec, isus+0.0001, irel)
          endop

          opcode    Operator, a, kkiiii
kamp, kfc, iatt, idec, isus, irel xin
acar      =         oscili(kamp, kfc)
          xout      acar*mxadsr:a(iatt, idec, isus+0.0001, irel)
          endop

          opcode    Operator, a, kkkiiii
          setksmps  1
afdb      init      0
kamp, kfc, kfdb, iatt, idec, isus, irel xin
afdb      *=        kfdb/(2*3.1415927)
acar      =         tablei:a(phasor:a(kfc)+afdb, -1, 1, 0, 1)*kamp
afdb      =         acar*mxadsr:a(iatt, idec, isus+0.0001, irel)
          xout      afdb
          endop

          instr     1
iscl      =         p5/5000                                     ; frequency scaling
iatt      =         .005                                        ; attack
idec      =         6                                           ; decay
irel      =         .1
ia        =         p4
ifr       =         p5
a6        Operator  iscl, ifr*13.3, iatt, idec/8, 0, irel       ; op6
a5        Operator  iscl+.3, ifr*7, iatt, idec/4, 0, irel       ; op5
a4        Operator  a5+a6, ia*iscl*.5, ifr*5, iatt, idec/2, 0, irel ; op4
a3        Operator  ia*4, ifr, iatt, idec, 0, irel              ; op3
a2        Operator  a3, ia, ifr, iatt, idec, 0, irel            ; op2
a1        Operator  ia*.1, 97, iatt, 0.01, 0, 0.01              ; op1
          outall    ((a1+a2+a4)*0.5)*3.8
          endin
</CsInstruments>
<CsScore>
i 1 0.00 3.8 0.12 130.81
i 1 0.00 3.8 0.12 196.0
i 1 0.00 3.8 0.12 329.63
i 1 0.00 3.8 0.12 493.88
i 1 1.90 1.9 0.12 587.33
i 1 2.90 0.9 0.12 493.88
i 1 4.00 3.8 0.12 174.61
i 1 4.00 3.8 0.12 220.0
i 1 4.00 3.8 0.12 329.63
i 1 4.00 3.8 0.12 392.0
i 1 5.90 1.9 0.12 523.25
i 1 6.90 0.9 0.12 440.0
i 1 8.00 5   0.12 98.0
i 1 8.00 5   0.12 174.61
i 1 8.00 5   0.12 246.94
i 1 8.00 5   0.12 329.63
i 1 9.50 3.5 0.12 440.0
e
</CsScore>
</CsoundSynthesizer>
