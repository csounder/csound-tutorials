<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-cross-fm-vuvuzela.csd: A Single Vuvuzela
; François Pinot. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         p3
iamp      =         p4
icps      =         p5
ifrq1     =         p6
ifrq2     =         p7
indx1     =         p8
indx2     =         p9
ifn1      =         p10
ifn2      =         p11
kenv      linen     iamp, 0.05, idur, 0.5
a1, a2    crossfm   ifrq1, ifrq2, indx1, indx2, icps, ifn1, ifn2
          outs      a1*kenv, a2*kenv
          endin
</CsInstruments>
<CsScore>
; sine wave
f 1 0 16384 10 1

i 1 0 10 0.9 1 468.106 466.349 1.008 1.003 1 1
e
</CsScore>
</CsoundSynthesizer>
