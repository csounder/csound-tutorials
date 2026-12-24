<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-wgbow.csd: One Bow Stroke
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Bow

kamp      =         .95
kfreq     =         440
kpres     =         3.0
krat      =         0.127236
kvibf     =         6.12723
ifn       =         1

kv        linseg    0, 0.5, 0, 1, 1, p3-0.5, 1
kvamp     =         kv * 0.01
a1        wgbow     kamp, kfreq, kpres, krat, kvibf, kvamp, ifn
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1  ; GEN 10

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
