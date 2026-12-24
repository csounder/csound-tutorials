<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-reverb.csd: Reverb after Schroeder
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     1

asig      poscil    .2, cpspch(p4), 1
          outs      asig*.81, asig*.81

ga1       +=        asig  ; add direct signal to global reverb

          endin

          instr     99    ; (highest instr number executed last)

arev      reverb    ga1, 1.5
          outs      arev*.81, arev*.81

ga1       =         0     ; clear
          endin
</CsInstruments>
<CsScore>
f 1 0 128 10 1  ; sine

i 1 0 0.1 7.00  ; short sounds
i 1 1 0.1 8.02
i 1 2 0.1 8.04
i 1 3 0.1 8.06

i 99 0 6  ; reverb runs for 6 seconds
e
</CsScore>
</CsoundSynthesizer>
