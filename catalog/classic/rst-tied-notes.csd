<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-tied-notes.csd: Tied Notes that Glide
; Eduardo Moguillansky. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         abs(p3)
iamp      =         p4
ipitch    =         p5
itie      tival

          if itie == 0 && p3 < 0 then
; start note
ioldamp   =         0
ioldpitch =         ipitch
          endif
aamp      cosseg    ioldamp, idur, iamp
kpitch    linseg    ioldpitch, idur, ipitch
asig      oscili    aamp, mtof(kpitch), -1, -1
          outch     1, asig
ioldpitch =         ipitch
ioldamp   =         iamp

          endin
</CsInstruments>
<CsScore>
i 1.1 0 -2 0.4 66
i 1.1 2 -2 0.4 67
i 1.1 4 2  0   67
i 1.2 0 -2 0.4 60
i 1.2 2 -2 0.4 59
i 1.2 4 -2 0   59
</CsScore>
</CsoundSynthesizer>
