<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-cfm.csd: Two Oscillators Bend Each Other
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

          instr     101
idur      =         p3
iamp      =         p4
ifrq1     =         p5
ifrq2     =         p6
idx1a     =         p7
idx1b     =         p8
idx2a     =         p9
idx2b     =         p10
kndx1     line      idx1a, idur, idx1b
kndx2     line      idx2a, idur, idx2b
kenv      linen     iamp, 0.05, idur, 0.2
a1, a2    crossfm   ifrq1, ifrq2, kndx1, kndx2, 1, 1, 1
a1        =         a1 * kenv
a2        =         a2 * kenv
          outs      a1, a2
ga1       =         ga1 + a1
ga2       =         ga2 + a2
          endin

          instr     1000
          denorm    ga1, ga2
aL, aR    freeverb  ga1, ga2, 0.5, 0.35, sr, 0
          outs      aL, aR
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1 0
i 101  0 15.1 0.2 440 557 3.5 -0.25 4.8 -6.45
i 1000 0 16
e
</CsScore>
</CsoundSynthesizer>
