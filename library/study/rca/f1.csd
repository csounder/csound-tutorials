<CsoundSynthesizer>
; Four tones, 6 in a second, twice. The second time they come in another order
; Dr.B & Dr.C, Dr.B's Csound Instrument Library, 2026
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

instr 1
asig   vco2 .8, cpsmidinn(p4), 12
aenv   linseg 0, .004, 1, p3-.008, .8, .004, 0
asig   butterlp asig*aenv*p5, 5000
       outs asig, asig
endin
</CsInstruments>
<CsScore>
i 1 0.1000 0.1667 76 0.072
i 1 0.2667 0.1667 64 0.154
i 1 0.4333 0.1667 83 0.158
i 1 0.6000 0.1667 57 0.269
i 1 0.7667 0.1667 76 0.240
i 1 0.9333 0.1667 64 0.320
i 1 1.1000 0.1667 83 0.240
i 1 1.2667 0.1667 57 0.320
i 1 1.4333 0.1667 76 0.202
i 1 1.6000 0.1667 64 0.211
i 1 1.7667 0.1667 83 0.115
i 1 1.9333 0.1667 57 0.096
i 1 2.8000 0.1667 76 0.072
i 1 2.9667 0.1667 83 0.115
i 1 3.1333 0.1667 64 0.211
i 1 3.3000 0.1667 57 0.269
i 1 3.4667 0.1667 76 0.240
i 1 3.6333 0.1667 83 0.240
i 1 3.8000 0.1667 64 0.320
i 1 3.9667 0.1667 57 0.320
i 1 4.1333 0.1667 76 0.202
i 1 4.3000 0.1667 83 0.158
i 1 4.4667 0.1667 64 0.154
i 1 4.6333 0.1667 57 0.096
e 5.70
</CsScore>
</CsoundSynthesizer>
