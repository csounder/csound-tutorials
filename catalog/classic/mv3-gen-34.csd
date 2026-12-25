<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-gen-34.csd: Three Partials from GEN34
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giPartials ftgen     1, 0, -6, -2, 1, 1, 0, 2, .5, 0
giMix     ftgen     2, 0, 262144, -34, 1, giPartials, 1

          instr     1
asig      poscil    .5, 400, giMix
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
