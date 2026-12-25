<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-feedback-delay-network.csd: Feedback Delay Network
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    FDN, aa, akki
aflt[]    init      4
amix[]    init      4
adel[]    init      4
il[]      fillarray .75, .5, .5, .25
ir[]      fillarray .25, .5, .5, .75
idel[]    fillarray 0.023, 0.031, 0.041, 0.047
imatrix[][] init      4, 4
imatrix[0][0] =         0
imatrix[0][1] =         1
imatrix[0][2] =         1
imatrix[0][3] =         0
imatrix[1][0] =         -1
imatrix[1][1] =         0
imatrix[1][2] =         0
imatrix[1][3] =         -1
imatrix[2][0] =         -1
imatrix[2][1] =         0
imatrix[2][2] =         0
imatrix[2][3] =         1
imatrix[3][0] =         0
imatrix[3][1] =         1
imatrix[3][2] =         -1
imatrix[3][3] =         0

asig, kg, kf, id xin
idel      =         idel*id
kg        *=        0.70710678
ki        =         0
          while ki < 4 do
kj        =         0
amix[ki]  =         asig
          while kj < 4 do
amix[ki]  =         amix[ki]+aflt[kj]*imatrix[ki][kj]*kg
kj        +=        1
          od
ki        +=        1
          od
adel[0]   delay     amix[0], idel[0]
aflt[0]   tone      adel[0], kf
adel[1]   delay     amix[1], idel[1]
aflt[1]   tone      adel[1], kf
adel[2]   delay     amix[2], idel[2]
aflt[2]   tone      adel[2], kf
adel[3]   delay     amix[3], idel[3]
aflt[3]   tone      adel[3], kf
al        =         0
ar        =         0
kj        =         0
          while kj < 4 do
al        +=        aflt[kj]*il[kj]
ar        +=        aflt[kj]*ir[kj]
kj        +=        1
          od
          xout      al, ar
          endop

          instr     1
asig      =         diskin2:a("fox.wav", 1, 0, 1)*linseg:k(1, p3-5, 1, .05, 0, 1, 0)
aL, aR    FDN       asig*.4, p4, p5, p6  ; feedback, damping, size
          outs      asig*.4+aL*.5, asig*.4+aR*.5
          endin
</CsInstruments>
<CsScore>
i 1 0  10 .7  6000 1
i 1 10 12 .97 4000 1.7
e
</CsScore>
</CsoundSynthesizer>
