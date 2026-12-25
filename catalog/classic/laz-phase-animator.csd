<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-phase-animator.csd: Three Saws, Slowly Animated
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisinetab =         ftgen(0, 0, 4097, 10, 1)
          opcode    SinModulate, a, a[]i
asigs[], ifreq xin
icount    =         lenarray(asigs)
iphaseAdj =         1 / icount
aphs      =         phasor(ifreq)
aout      =         0
kndx      =         0
          until (kndx >= icount) do
aphsAdj   =         ((kndx / icount) * aphs) % 1.0
amod      =         tablei:a(aphsAdj, gisinetab, 1)
aout      +=        asigs[kndx] * ((amod + 1) / 3)
kndx      +=        1
          od
          xout      aout
          endop

          instr     1
ipch      =         cps2pch(p4, 12)
iamp      =         ampdbfs(p5)
asigs[]   init      3
aenv      linsegr   0, 0.01, .5, 0.01, .45, 2.25, 0
asigs[0]  vco2      iamp, ipch
asigs[1]  vco2      iamp, ipch * 2
asigs[2]  vco2      iamp, ipch * 3
          outall    (moogladder(SinModulate(asigs, 0.75)*aenv, 2000, .3))*3.2
          endin
</CsInstruments>
<CsScore>
i 1 0  10 8.00 -12
i 1 2  8  8.04 -12
i 1 4  6  8.08 -12
i 1 10 9  7.09 -12
i 1 12 7  8.02 -12
i 1 14 5  8.05 -12
e
</CsScore>
</CsoundSynthesizer>
