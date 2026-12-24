<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bl-triangle.csd: Triangle with a Movable Peak
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         p4
ic        =         50
idutycycle =         .25
aphasor1  phasor    icps
aphasor2  phasor    icps, idutycycle
aramp1    =         2*aphasor1-1
aramp2    =         2*aphasor2-1
aparabolic1 =         .5*aramp1*aramp1-sqrt(ic*ic+1)*sqrt(ic*ic*aramp1*aramp1+1)/(ic*ic)
aparabolic2 =         .5*aramp2*aramp2-sqrt(ic*ic+1)*sqrt(ic*ic*aramp2*aramp2+1)/(ic*ic)
aout      =         aparabolic1-aparabolic2
adeclick  linseg    0, 1/icps, 1, p3-2/icps, 1, 1/icps, 0
          outall    (adeclick*aout)*2.4
          endin
</CsInstruments>
<CsScore>
i 1 0 6 220
e
</CsScore>
</CsoundSynthesizer>
