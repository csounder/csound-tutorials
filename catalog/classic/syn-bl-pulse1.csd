<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bl-pulse1.csd: Pulse Wave from a Square Root
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         p4
ic        =         50
idutyc    =         .25
aphasor1  phasor    icps
aphasor2  phasor    icps, idutyc
aramp1    =         2*aphasor1-1
aramp2    =         2*aphasor2-1
asaw1     =         aramp1-aramp1*sqrt(ic*ic+1)/sqrt(ic*ic*aramp1*aramp1+1)
asaw2     =         aramp2-aramp2*sqrt(ic*ic+1)/sqrt(ic*ic*aramp2*aramp2+1)
aout      =         .5*(asaw1-asaw2)
adeclick  linseg    0, 1/icps, 1, p3-2/icps, 1, 1/icps, 0
          outall    adeclick*aout
          endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
