<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-noise-formants.csd: Noise Through Four Doors
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    BPBnk, a, ai[]kio
asig, ifc[], kQ, iN, icnt xin
          if icnt >= iN-1 goto cont
afil      BPBnk     asig, ifc, kQ, iN, icnt+1
cont:
          xout      afil + butterbp(asig, ifc[icnt], ifc[icnt]/kQ)
          endop

          instr     1
a1        rand      p4
ifc[]     fillarray 700, 1500, 5100, 8000
a2        BPBnk     a1, ifc, 10, lenarray(ifc)
          outall    (linenr:a(a2, .5, 1, .01))*3.6
          endin
</CsInstruments>
<CsScore>
i 1 0 8 .3
e
</CsScore>
</CsoundSynthesizer>
