<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-eq.csd: Four Settings of a Parametric EQ
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     15
ifc       =         p4                        ; Center / Shelf
iq        =         p5                        ; Quality factor sqrt(.5) is no resonance
iv        =         ampdb(p6)                 ; Volume Boost/Cut
imode     =         p7                        ; Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
kfc       linseg    ifc*2, p3, ifc/2
asig      soundin   "hamlet.aif"              ; Random number source for testing
aout      pareq     asig, kfc, iv, iq, imode  ; Parmetric equalization
          outs      aout*.3, aout*.3          ; Output the results
          endin
</CsInstruments>
<CsScore>
; SCORE:
;    Sta  Dur  Fcenter  Q        Boost/Cut(dB)  Mode
i 15 0 5 10000 .2   12  1
i 15 + . 5000  .2   12  1
i 15 . . 1000  .707 -12 2
i 15 . . 5000  .1   -12 0
e
</CsScore>
</CsoundSynthesizer>
