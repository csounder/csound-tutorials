<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-fm-wurlie.csd: A Wurlitzer Note with fmwurlie
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kamp      =         30000
kfreq     =         440
kc1       =         6
kc2       =         1
kvdepth   =         0.005
kvrate    =         6
ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         2
ivfn      =         1

a1        fmwurlie  kamp, kfreq, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn
          outall    a1/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1  ; GEN10
f 2 0 256 1 "fwavblnk.aiff" 0 0 0  ; GEN1

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
