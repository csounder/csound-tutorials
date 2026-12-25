<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-voice-crossed.csd: One Voice Speaks, Another Colors It
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iamp1     =         1
iamp2     =         0
ifmod     =         1
k1        line      0, p3, 2
k2        line      0, p3, 5
          pvbufread k2, "hamlet.pvc"
a1        pvcross   k1, 1, "perotin.pvc", iamp1, iamp2
          outs      a1, a1
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0 2.047

i 1 3 1.982

e
</CsScore>
</CsoundSynthesizer>
