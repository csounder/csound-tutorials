<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-fifth-above.csd: A Harmony That Knows the Pitch
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ifn       ftgen     1, 0, 16385, 20, 2, 1  ; a Hanning window fades the two taps
          opcode    PitchShifter, a, akkip
asig, kp, kdel, ifn, imax xin
kfm       =         (kp-1)/kdel
amd1      phasor    -kfm
amd2      phasor    -kfm, 0.5
admp      delayr    imax
atp1      deltap3   amd1*kdel
atp2      deltap3   amd2*kdel
          delayw    asig
          xout      atp1*tablei:a(amd1, ifn, 1) + atp2*tablei:a(amd2, ifn, 1)
          endop

          instr     1
ain       diskin2   "fox.wav", 1, 0, 1     ; the live input
kf, ka    pitchamdf ain, 100, 600
kf        =         kf < 100 ? 100 : (kf > 600 ? 600 : kf)
kdel      =         2/kf
kdel      port      kdel, 0.01, 0.1
asig      PitchShifter ain, p4, kdel, 1
          outall    (asig+ain)*.5
          endin
</CsInstruments>
<CsScore>
i 1 0   5.5 1.5
i 1 5.5 5.5 1.25
i 1 11  5.5 .5
e
</CsScore>
</CsoundSynthesizer>
