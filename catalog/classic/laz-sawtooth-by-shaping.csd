<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-sawtooth-by-shaping.csd: A Sawtooth out of a Square
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     1, 0, 16385, 10, 1
giTanh    ftgen     2, 0, 16385, "tanh", -157, 157  ; the transfer function: tanh
giScl     ftgen     3, 0, 8193, 4, 2, 1             ; keeps the level even

          opcode    Waveshape, a, kkkii
kamp, kf, kndx, itf, igf xin
asin      oscili    0.5*kndx, kf
awsh      tablei    asin, itf, 1, 0.5
kscl      tablei    kndx, igf, 1
          xout      awsh*kamp*kscl
          endop

          opcode    Sawtooth, a, kkkii
kamp, kf, kndx, itf, igf xin
amod      oscili    1, kf, -1, 0.25
asq       Waveshape kamp*0.5, kf, kndx, itf, igf
          xout      asq*(amod + 1)
          endop

          instr     1
kndx      expseg    .02, p3*.4, .6, p3*.6, .03
asig      Sawtooth  p4, p5, kndx, giTanh, giScl
          outall    linenr:a(dcblock2(asig), .01, .2, .01)
          endin
</CsInstruments>
<CsScore>
i 1 0 3 .4 110
i 1 3 3 .4 146.8
i 1 6 3 .4 98
i 1 9 5 .4 55
e
</CsScore>
</CsoundSynthesizer>
