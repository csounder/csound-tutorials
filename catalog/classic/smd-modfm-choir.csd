<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-modfm-choir.csd: Choir from Modified FM
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimx      =         14
gife      =         ftgen(3, 0, 131072, "exp", 0, -gimx, 1)

          opcode    ModFMOp, a, kaakkk
kamp, aph, amod, kfo, kfc, kQ xin
kbw       =         kfc/kQ
icor      =         4.*exp(-1)
k2        =         exp(-kfo/(.29*kbw*icor))
kg2       =         2*sqrt(k2)/(1.-k2)
kndx      =         kg2*kg2/(2*gimx)
kfn       =         kfc/kfo
kn        =         int(kfn)
ka        =         kfn - kn
aexp      =         exp(kndx*(amod-1))
acos1     =         tablei:a(aph*kn, -1, 1, 0.25, 1)
acos2     =         tablei:a(aph*(kn+1), -1, 1, 0.25, 1)
acos      =         (ka*acos2 + (1-ka)*acos1)*aexp
          xout      kamp*acos
          endop

          opcode    Voice, a, kkk[]k[]k[]
ka, kf, kA[], kF[], kQ[] xin
aph       =         phasor:a(kf)
asin      =         tablei:a(aph, -1, 1, 0.25, 1)
a1        =         ModFMOp(kA[0], aph, asin, kf, kF[0], kQ[0])
a2        =         ModFMOp(kA[1], aph, asin, kf, kF[1], kQ[1])
a3        =         ModFMOp(kA[2], aph, asin, kf, kF[2], kQ[2])
a4        =         ModFMOp(kA[3], aph, asin, kf, kF[3], kQ[3])
a5        =         ModFMOp(kA[4], aph, asin, kf, kF[4], kQ[4])
          xout      (a1+a2+a3+a4+a5)*ka
          endop

          instr     1
ia        =         p4/3
ifr       =         p5
kA[]      fillarray 1, 0.5, 0.42, 0.38, 0.08
kF[]      fillarray 650, 1080, 2650, 2900, 3250
kQ[]      fillarray 8, 10, 12, 14, 18
kvib      =         oscili(0.004, 4)
krnd      =         randi(0.004+kvib, 7)
asig1     =         Voice(ia, ifr*(1+kvib), kA, kF, kQ)
asig2     =         Voice(ia, ifr*(1+krnd), kA, kF, kQ)
asig3     =         Voice(ia, ifr*(1-krnd), kA, kF, kQ)
amix      =         linenr:a((asig1+asig2+asig3), 0.1, 0.1, 0.01)
          outall    amix
          endin
</CsInstruments>
<CsScore>
i 1 0.00  4.2 0.12 130.81
i 1 0.00  4.2 0.12 196.0
i 1 0.00  4.2 0.12 329.63
i 1 4.00  4.2 0.12 123.47
i 1 4.00  4.2 0.12 196.0
i 1 4.00  4.2 0.12 293.66
i 1 8.00  4.2 0.12 110.0
i 1 8.00  4.2 0.12 220.0
i 1 8.00  4.2 0.12 261.63
i 1 12.00 6   0.12 98.0
i 1 12.00 6   0.12 196.0
i 1 12.00 6   0.12 246.94
e
</CsScore>
</CsoundSynthesizer>
