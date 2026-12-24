<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; net-ex1.csd: Three Sines Bend
; Unknown author. From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kpitcheg  linseg    1, p3/2, p6, p3/2, 1
kenv      linen     p4, 1, p3, .25
asig1     oscil     kenv, p5*kpitcheg, 1
asig2     oscil     kenv, (p5+10)*kpitcheg, 1
asig3     oscil     kenv, (p5-10)*kpitcheg, 1
amix      =         asig1 + asig2 + asig3
          outall    amix
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 0 5 .284 440 2
s
i 1 0 5 .284 140 4
s
i 1 0 5 .284 40 8
s
i 1 0 5 .284 4444 -12
s
i 1 0 5 .284 10 202
s
e
</CsScore>
</CsoundSynthesizer>
