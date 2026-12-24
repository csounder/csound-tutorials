<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-brown-noise.csd: Brown Noise, Sample by Sample
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    brown_noise, a, 0

kval      init      random:i(-1, 1)
aout      init      0
asig      =         random:a(-0.1, 0.1)
kndx      =         0

          until (kndx >= ksmps) do
kval      =         mirror((kval + asig[kndx]), -1.0, 1.0)
aout[kndx] =         kval
kndx      +=        1
          od

          xout      aout

          endop

          instr     1
asig      =         brown_noise()
asig      *=        0.5
          outc      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
