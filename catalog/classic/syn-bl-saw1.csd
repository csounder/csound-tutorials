<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bl-saw1.csd: Sawtooth from a Square Root
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         p4
ic        =         50
aphasor   phasor    icps
aramp     =         2*aphasor-1
aout      =         aramp-aramp*sqrt(ic*ic+1)/sqrt(ic*ic*aramp*aramp+1)
adeclick  linseg    0, 1/icps, 1, p3-2/icps, 1, 1/icps, 0
          outall    adeclick*aout
          endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
