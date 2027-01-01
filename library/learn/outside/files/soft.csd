<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; soft.csd: plays the opcode that you have compiled from soft.cpp
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

instr 1
ain    = 2*phasor:a(220)-1           ; a sawtooth
asig   soft ain, .05                 ; your opcode
       outall asig*.5*linseg:a(0, .02, 1, p3-.12, 1, .1, 0)
endin
</CsInstruments>
<CsScore>
i 1 0 3
</CsScore>
</CsoundSynthesizer>
