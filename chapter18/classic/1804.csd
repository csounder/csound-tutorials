<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1804.csd: A Simple Analog Synthesizer
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gklfo     init      0
gkpch     init      0
gkad      init      0

          instr     1807                        ; LFO
gklfo     oscil     p4, p5, 1
          endin

          instr     1808                        ; ADSR
gkad      linseg    0, p3*p4, 1, p3*p5, p6, p3*p7, 0
gkpch     =         cpspch(p8)
          endin

          instr     1809                        ; VCO
iamp      =         p4*0.333
kpch      =         gkpch*(1+0.04*gklfo)
avco1     oscil     iamp, kpch*(1-p5), 2        ; p4=%DETUNE
avco2     oscil     iamp, kpch, 2
avco3     oscil     iamp, kpch*(1+p5), 2
avcos     =         avco1+avco2+avco3
asig      =         gkad*avcos
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1   ; sine
f2   0  2     2 1 -1 ; a square wave in two points

; LFO
; ins   strt  dur  depth  rate
i 1807  0     1.8  0.26   4.30

; ENVELOPES AND PITCHES
; ins   strt  dur  attack  decay  sustain  release  pch
i 1808  0     0.6  0.05    0.12   0.43     0.32     8.00
i 1808  +     0.6  0.08    0.12   0.30     0.45     8.02
i 1808  +     0.6  0.08    0.12   0.30     0.45     8.05

; OSCILLATORS
; ins   strt  dur  amp  detune
i 1809  0     1.8  0.6  0.02
</CsScore>
</CsoundSynthesizer>
