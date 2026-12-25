<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-simple-reverb.csd: Simple Reverberator
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    simpleverb, a, apP
ain, itail, kmix xin
afdbk     init      0
ares1     nestedap  ain+afdbk*0.4, 2, itail, 0.197*itail, 0.31, 0.123*itail, 0.21
ares2     nestedap  ares1*0.5, 2, itail, 0.1933*itail, 0.21, 0.115*itail, 0.11
afdbk     butterbp  ares1, 1000, 20, 1
aout      ntrpol    ares2, ain, kmix
          xout      aout
          endop

          instr     1
kdry      init      0.3  ; Dry, 0 to 1
ain       diskin2   "drumloop.aif", 1, 0, 1
asig      simpleverb ain, 3, kdry
          outs      asig*3.2, asig*3.2
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
