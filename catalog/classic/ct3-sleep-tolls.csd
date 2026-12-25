<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-sleep-tolls.csd: Sleep Tolls
; René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

p3        =         p3*1.2

ilen      =         p3
idens     =         1000
iamp      =         ampdb (p4)
ifrq      =         cpspch(p5)

a_grain_d init      0
a_grain_dd init      0
a_grain_ddd init      0
a_grain_dddd init      0

kbend     expseg    2.02, ilen, 0.98
kpoff     expseg    1.1, ilen, 0.9

kenv      linseg    0, 0.02, iamp, ilen - 0.02, 0

kenvs1    linseg    0, ilen/7, 0.3, 4*ilen/7, 1, 2*ilen/7, 0
a_s1      oscili    kenvs1 * iamp, ifrq / 2, 1

kenvs2    linseg    0, ilen/7, 0.1, 4*ilen/7, 1, 2*ilen/7, 0
a_s2      oscili    kenvs2 * 0* iamp, ifrq, 1

a_grain   grain     kenv, ifrq * kbend, idens, 10, ifrq * kpoff, 1/ifrq, 1, 2, 0.2

k_d       expseg    0.7, ilen, 0.1

a_grain_d =         (1-k_d) * a_grain_d + k_d * a_grain
a_grain_dd =         (1-k_d) * a_grain_d + k_d * a_grain

a_grain_d delay     a_grain_d, 0.98/ifrq
a_grain_dd delay     a_grain_dd, 0.99/ifrq
a_grain_ddd delay     a_grain_ddd, 1.00/ifrq
a_grain_dddd delay     a_grain_dddd, 1.01/ifrq

a_out_l   butterbp  (a_grain_d  + a_grain_ddd )/2, ifrq, 10
a_out_r   butterbp  (a_grain_dd + a_grain_dddd)/2, ifrq, 10

          outs      (a_out_l*4+ a_s1 + a_s2)/1560, (a_out_r*4 + a_s1 + a_s2)/1560

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 10 1 .3 .1 0 .2 .02 0 .1 .04

i 1 0 3 60 7.04
i 1 + 3 60 7.04
i 1 + 3 60 7.07
i 1 + 3 60 7.02
i 1 + 3 60 7.04

; i1  0  3   60   9.04
; i1  +  3   60   9.07
; i1  +  3   60   9.02
; i1  +  3   60   9.07
; i1  +  3   60   9.04
</CsScore>
</CsoundSynthesizer>
