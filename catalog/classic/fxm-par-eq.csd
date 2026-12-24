<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-par-eq.csd: A Parametric Equalizer on Noise
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     15

ifc       =         p4                        ; Center / Shelf
kq        =         p5                        ; Quality factor sqrt(.5) is no resonance
kv        =         ampdb(p6)                 ; Volume Boost/Cut
imode     =         p7                        ; Mode 0=Peaking EQ, 1=Low Shelf, 2=High Shelf
kfc       linseg    ifc*2, p3, ifc/2
asig      rand      .153                      ; Random number source for testing
aout      pareq     asig, kfc, kv, kq, imode  ; Parmetric equalization
          outs      aout, aout                ; Output the results

          endin
</CsInstruments>
<CsScore>
;    Sta  Dur  Fcenter  Q        Boost/Cut(dB)  Mode
i 15 0 1 10000 .2   12  1
i 15 + . 5000  .2   12  1
i 15 . . 1000  .707 -12 2
i 15 . . 5000  .1   -12 0
e
</CsScore>
</CsoundSynthesizer>
