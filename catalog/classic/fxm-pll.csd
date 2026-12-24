<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-pll.csd: Follow the Pitch with a Phase Lock
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kd        =         p4
a1        diskin2   p5, 1, 0, 1
apitch, aloc plltrack  a1, kd
krms      rms       a1
krms      port      krms, 0.01
asig      buzz      krms, apitch, 10, 1
          outs      asig, asig  ; mix in some dry signal as well

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1  ; sine wave

i 1 0 6 0.1 "sp_fox.wav"
i 1 7 6 0.3 "sp_fox.wav"  ; more feedback
s
i 1 0 6 0.1 "mu_singFemale1.aif"
i 1 7 6 0.6 "mu_singFemale1.aif"  ; more feedback
s
i 1 0 6 0.1 "mu_oboeScale.aif"
i 1 7 6 0.3 "mu_oboeScale.aif"  ; more feedback

e
</CsScore>
</CsoundSynthesizer>
