<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-phase-bender.csd: The Bent Phase
; Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kd        =         oscili:k(0.5, 2) + 0.5
kv        =         oscili:k(0.5, 1.5) + 0.5
aph       =         vps(phasor(p5), kd, kv)
asig      =         p4*tablei:a(aph, -1, 1, 0.25, 1)
asig      =         (linenr(asig, 0.1, 0.1, 0.01))
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 10 0.5 110
</CsScore>
</CsoundSynthesizer>
