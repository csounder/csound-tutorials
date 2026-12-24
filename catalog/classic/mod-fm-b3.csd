<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-fm-b3.csd: A Hammond Note with fmb3
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kamp      =         15000
kfreq     =         220
kc1       =         5
kc2       =         5
kvdepth   =         0.005
kvrate    =         6
ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         1
ivfn      =         1

a1        fmb3      kamp, kfreq, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn
          outall    a1/37664

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 10 1  ; GEN10

; Play Instrument #1 for two seconds.
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
