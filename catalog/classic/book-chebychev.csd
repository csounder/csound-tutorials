<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-chebychev.csd: One Sine, One Polynomial
; Erik Spjut. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig      oscili    16384, 440, 1

ahm       tablei    asig, 2

          outall    ahm*.85

          endin
</CsInstruments>
<CsScore>
f 1 0 32769 10 1  ; sinusoid

f 2 0 32769 13 1 1 0 1  ; h0 = 0 h1 = 1

i 1 0 2
</CsScore>
</CsoundSynthesizer>
