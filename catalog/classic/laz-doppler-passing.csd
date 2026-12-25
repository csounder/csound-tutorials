<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-doppler-passing.csd: Something Drives Past
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Doppler, a, aki
asig, kp, imax xin
ic        =         344
admp      delayr    imax/ic
adop      deltap3   a(kp)/ic
kscal     =         kp > 1 ? 1/kp : 1
          delayw    asig*kscal
          xout      adop
          endop

          instr     1
kpos      =         abs(line:k(-p5, p3, p5))+2  ; it comes, passes at 2 metres, and goes
asig      =         vco2:a(.4, p4)+vco2:a(.4, p4*1.26)
asig      =         butterlp(asig, 2500)
adop      Doppler   asig, portk(kpos, .03), p5+10
kpan      linseg    0, p3*.4, .05, p3*.2, .95, p3*.4, 1
aL, aR    pan2      adop*1.5, kpan
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 6 330 90
i 1 6 9 220 120
e
</CsScore>
</CsoundSynthesizer>
