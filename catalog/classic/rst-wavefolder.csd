<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-wavefolder.csd: Fold a Sine
; Bill Alves. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10
; wavefolding instrument
; p4=amp, p5=pch, p6='amount' of folding
; folding increases in triangular envelope over life of note
ifreq     =         cpspch(p5)
iamp      =         p4
kmenv     linseg    1, p3/2, 1/p6, p3/2, 1
kaenv     linseg    0, 0.1, iamp, p3-0.2, iamp, 0.1, 0
asig      oscil     1, ifreq
aout      mirror    asig, -1*kmenv, kmenv
          outall    aout*kaenv/kmenv
          endin
</CsInstruments>
<CsScore>
i 10 0 10 0.5 8.00 10
</CsScore>
</CsoundSynthesizer>
