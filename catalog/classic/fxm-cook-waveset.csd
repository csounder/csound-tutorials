<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-waveset.csd: Waveset Loop
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Waveset Loop 1

asig      diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1
kline     line      1, p3, 40
a2        waveset   asig, kline
          outall    a2

          endin
</CsInstruments>
<CsScore>
i 1 0 20 20
</CsScore>
</CsoundSynthesizer>
