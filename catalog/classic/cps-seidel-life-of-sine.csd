<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-seidel-life-of-sine.csd: Life of Sine
; Dave Seidel. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTblSz   init      1048577

; sine wave
giFn1     ftgen     1, 0, giTblSz, 10, 1

; initial ratio of oscillator 2 (31/16)
gkf2      init      1.9375

; initial ratio of oscillator 3 (16/32
gkf3      init      0.516129

          opcode    pan_equal_power, aa, ak
ain, kpan xin
kangl     =         1.57079633 * (kpan + 0.5)
          xout      ain*sin(kangl), ain*cos(kangl)
          endop

          instr     1          ; oscillator 1
idur      =         p3         ; duration
iamp      =         ampdb(p4)  ; amplitude
ifn       =         p5         ; function table number
ifreq     =         p6         ; frequency
ipan      =         p7         ; pan (-0.5 to 0.5)
irise     =         p8         ; rise time
ifall     =         p9         ; fall time

kenv      linen     iamp, irise, idur, ifall
aout      poscil3   kenv, ifreq, ifn

aLeft, aRight pan_equal_power aout, ipan
          outc      aLeft*0.324, aRight*0.324
          endin

          instr     2          ; oscillator 2
idur      =         p3         ; duration
iamp      =         ampdb(p4)  ; amplitude
ifn       =         p5         ; function table number
ifreq     =         p6         ; frequency
ipan      =         p7         ; pan (-0.5 to 0.5)
irise     =         p8         ; rise time
ifall     =         p9         ; fall time

kenv      linen     iamp, irise, idur, ifall
aout      poscil3   kenv, ifreq*gkf2, ifn

aLeft, aRight pan_equal_power aout, ipan
          outc      aLeft*0.324, aRight*0.324
          endin

          instr     3          ; oscillator 3
idur      =         p3         ; duration
iamp      =         ampdb(p4)  ; amplitude
ifn       =         p5         ; function table number
ifreq     =         p6         ; frequency
ipan      =         p7         ; pan (-0.5 to 0.5)
irise     =         p8         ; rise time
ifall     =         p9         ; fall time

kenv      linen     iamp, irise, idur, ifall
aout      poscil3   kenv, ifreq*gkf3, ifn

aLeft, aRight pan_equal_power aout, ipan
          outc      aLeft*0.324, aRight*0.324
          endin

          instr     4          ; untitled
kphase    line      p4, p3, p5
gkf2      tablei    kphase, p6, 1
          endin

          instr     5          ; untitled
kphase    line      p4, p3, p5
gkf3      tablei    kphase, p6, 1
          endin
</CsInstruments>
<CsScore>
f 2 0 16384 -7 1.9375 15564.7998046875 1.015625 819.2001953125 1.015625
f 3 0 16384 -7 0.5161290169 15564.7998046875 0.9846153855 819.2001953125 0.9838319421

i 1 0.0  240 -6.5 1 240 0    0.1 4
i 2 5.0  235 -6.5 1 240 -0.4 0.1 4
i 3 10.0 230 -6.5 1 240 0.4  0.1 4
i 4 15.0 225 0.0  1 2
i 5 15.0 225 0.0  1 3
e
</CsScore>
</CsoundSynthesizer>
