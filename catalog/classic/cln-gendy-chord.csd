<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cln-gendy-chord.csd: A Chord of Gendy
; Richard Boulanger. From The Csound Catalog: Dr.B's Collections: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

aout      gendy     0.2, .2, 1, 1, 1, cpsmidinn(p4), cpsmidinn(p4), 0.1, 0.1
aL, aR    reverbsc  aout, aout, 0.8, 15000, 44100, 0.5, 1
          outs      aL*.82, aR*.82

          endin
</CsInstruments>
<CsScore>
i 1 0 10 60
i 1 0 10 63
i 1 0 10 67
e
</CsScore>
</CsoundSynthesizer>
