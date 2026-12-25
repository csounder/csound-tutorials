<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-hopalong.csd: Hop Along the Fractal
; Christian Bacher. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    hopafunci, ii, iiiii
ix, iy, ia, ib, ic xin
isign     signum    ix
ixx       =         iy - isign * sqrt(abs(ib*ix - ic))
iyy       =         ia - ix
          xout      ixx, iyy
          endop

          opcode    hopafunc, kk, kkkkk
kx, ky, ka, kb, kc xin
ksign     signum    kx
kxx       =         ky - ksign * sqrt(abs(kb*kx - kc))
kyy       =         ka - kx
          xout      kxx, kyy
          endop

          opcode    hopaoffset, ii, iiii
isec, ia, ib, ic xin
ismps     =         isec * sr
ik        =         0
ix        =         0
iy        =         0
loop:
ix, iy    hopafunci ix, iy, ia, ib, ic
          loop_lt   ik, 1, ismps, loop
          xout      ix, iy
          endop

          opcode    ophopa, aakk, kkkkk
kx, ky, ka, kb, kc xin
kcount    =         0
asig      init      0
asig2     init      0
          while kcount < ksmps do
kx, ky    hopafunc  kx, ky, ka, kb, kc
kfval     =         kx/15
kfval2    =         ky/15
          if kfval > 1 || kfval < -1 then
kfval     =         0
          endif
          if kfval2 > 1 || kfval2 < -1 then
kfval2    =         0
          endif
asig[kcount] =         kfval
asig2[kcount] =         kfval2
kcount    =         kcount + 1
          od
          xout      asig, asig2, kx, ky
          endop

          instr     1
ix, iy    hopaoffset p7, p4, p5, p6

kx        init      ix
ky        init      iy

aoutL, aoutR, kxx, kyy ophopa    kx, ky, p4, p5, p6
kx        =         kxx
ky        =         kyy
aoutL     dcblock   aoutL
aoutR     dcblock   aoutR
aoutL     dam       aoutL, 0.2, 0.1, 10, 0.01, 0.01
aoutR     dam       aoutR, 0.2, 0.1, 10, 0.01, 0.01

aL        clfilt    aoutL, 3000, 0, 2, 1
aR        clfilt    aoutR, 3000, 0, 2, 1
arevR, arevL reverbsc  aR, aL, 0.6, 12000, 44100, 0.5, 1
aoutR     =         arevR + aR
aoutL     =         arevR + aL

          outs      aoutL*2.2, aoutR*2.2
          endin
</CsInstruments>
<CsScore>
; i1 0 300 0.01 0.01 0.1 0
; i1 0 300 0.01 0.01 0.25 0
; i1 0 300 0.01 0.02 0.08 0
; i1 0 300 0.81 0.12 1 10
; i1 0 300 0.11 0.12 0.5 10
; i1 0 180 0.01 0.08 -1 0
; i1 0 180 0.01 0.08 -0.5 0
; i1 0 180 -5.2 6.81 -3.2 0
i 1  0 36  0.01 0.02 -1   0
</CsScore>
</CsoundSynthesizer>
