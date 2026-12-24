<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-tape-line.csd: A Tape That Is Not Quite Steady
; Shengzheng Zhang. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gareverbl init      0
gareverbr init      0

          instr     1

kcps      =         cpspch(p5)

a99       lfo       100, 0.1        ; osc to mod v delay speed
k2        lfo       0.2, 0.5        ; automatic panning
k3        =         k2 + 0.2        ; value accumulated
k4        =         k3 + 0.1
k5        linen     1, 0.1, p3, p3-0.1
a1        oscil     p4, kcps, 1
ad2       vdelay    a1, a99, 10000  ; chorus delay line, controlled by a99 to create a tape effect
ad3       vdelay    a1, a99, 10000
ad4       vdelay    a1, a99, 10000
ad5       vdelay    a1, a99, 10000

          outs      (a1*(1+k2)+ad2*(1+k3)+ad3+ad4*(1+k4)+ad5)/5*k5, (a1+ad2*(1-k2)+ad3+ad4*(1-k3)+ad5*(1+k4))/5*k5

          vincr     gareverbl, (a1*(1+k2)+ad2*(1+k3)+ad3+ad4*(1+k4)+ad5)/10
          vincr     gareverbr, (a1+ad2*(1-k2)+ad3+ad4*(1-k3)+ad5*(1+k4))/10

          endin

          instr     99              ; global reverb
aL, aR    reverbsc  gareverbl, gareverbr, 0.95, 12000, sr, 0.5, 1
          outs      aL, aR

          clear     gareverbl
          clear     gareverbr
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 .5 .333 .25 .2 .166 .142 .125 .111 .1 .09 .083 .076 .071 .066 .062

i 1 0 10 .305 5.05

i 99 0 60
</CsScore>
</CsoundSynthesizer>
