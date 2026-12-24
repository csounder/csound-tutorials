<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-ephasor.csd: A Formant from a Phasor
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p4
ifr       =         p5
kfr       expon     ifr, p3, 2*ifr

kfc       expon     2000, p3, 4000
kq        =         10
kbw       =         kfc/kq
kR        =         1 - 3.1415927*(kbw/sr)

k1        =         kfc/kfr
kn        =         int(k1)
k1        =         k1 - kn

amod, aph ephasor   kfr, kR
aosc1     table     aph*kn, -1, 1, 0, 1
aosc2     table     aph*(kn+1), -1, 1, 0, 1

asig      =         iamp*(aosc1*(1 - k1) + aosc2*k1)*amod
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
i 1 0 10 0.5 220

e
</CsScore>
</CsoundSynthesizer>
