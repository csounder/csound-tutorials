<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-modfm-sweep.csd: A Resonant Filter That Is None
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gimx      =         14
gife      =         ftgen(3, 0, 131072, "exp", 0, -gimx, 1)

          opcode    ModFM, a, kkkk
kamp, kfo, kfc, kbw xin
icor      =         4.*exp(-1)
k2        =         exp(-kfo/(.29*kbw*icor))
kg2       =         2*sqrt(k2)/(1.-k2)
kndx      =         kg2*kg2/(2*gimx)
aph       =         phasor:a(kfo)
amod      =         tablei:a(aph, -1, 1, 0.25, 1)
kf        =         kfc/kfo
kfn       =         int(kf)
ka        =         kf - kfn
aexp      =         table:a(kndx*(1-amod), gife, 1)
acar1     =         tablei:a(aph*kfn, -1, 1, .25, 1)
acar2     =         tablei:a(aph*(kfn+1), -1, 1, .25, 1)
asig      =         (ka*acar2 + (1-ka)*acar1)*aexp
          xout      asig*kamp
          endop

          opcode    ModFMOp, a, kaakkk
kamp, aph, amod, kfo, kfc, kQ xin
kbw       =         kfc/kQ
icor      =         4.*exp(-1)
k2        =         exp(-kfo/(.29*kbw*icor))
kg2       =         2*sqrt(k2)/(1.-k2)
kndx      =         kg2*kg2/(2.*gimx)
kfn       =         kfc/kfo
kn        =         int(kfn)
ka        =         kfn - kn
aexp      =         table:a(kndx*(1-amod), gife, 1)
acos1     =         tablei:a(aph*kn, -1, 1, 0.25, 1)
acos2     =         tablei:a(aph*(kn+1), -1, 1, 0.25, 1)
acos      =         (ka*acos2 + (1-ka)*acos1)*aexp
          xout      kamp*acos
          endop

          opcode    Resonans, a, kkkk
ka, kf, kc, kQ xin
aph       =         phasor:a(kf)
amod      =         tablei:a(aph, -1, 1, 0.25, 1)
asig2     =         ModFMOp(ka, aph, amod, kf, kc, kQ)
asig1     =         ModFMOp(ka, aph, amod, kf, kf, 1)
          xout      asig2+asig1
          endop

          instr     1
ia        =         p4
ifr       =         p5
kc        linsegr   1000+p5, 10, 3000+p5, 0.3, 2000
kQ        =         15
asig1     =         Resonans(ia, ifr, kc, kQ)
amix      =         linenr:a(asig1, 0.1, 0.1, 0.01)
          outall    amix
          endin
</CsInstruments>
<CsScore>
i 1 0.00  6 0.3 55
i 1 6.00  3 0.3 82.4
i 1 9.00  3 0.3 73.4
i 1 12.00 8 0.3 55
e
</CsScore>
</CsoundSynthesizer>
