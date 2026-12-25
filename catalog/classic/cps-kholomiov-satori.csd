<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-kholomiov-satori.csd: Satori
; Anton Kholomiov. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Anton Kholomiov

ir9       vco2init  8, 3
irlft     =         ir9
giPort    init      1
          opcode    FreePort, i, 0
          xout      giPort
giPort    =         giPort + 1
          endop

          instr     21

          endin

          instr     20
          event_i   "i", 19, 604800.0, 1.0e-2
          endin

          instr     19
          turnoff2  18, 0.0, 0.0
          exitnow
          endin

          instr     18
ir1       =         1.0
ir2       =         0.0
ar0       noise     ir1, ir2
arl0      init      0.0
arl1      init      0.0
kr0       linseg    1.0, 30.0, 1.0, 12.5, 0.0, 1.0, 0.0
ar1       upsamp    kr0
ir10      =         2.0
ir11      =         0.5
ir12      =         0.2
kr0       loopseg   ir10, ir2, 0.0, ir1, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2
ir14      =         1.0e-3
kr1       portk     kr0, ir14
ar2       upsamp    kr1
ar3       =         (0.5 * ar2)
ir17      =         50.0
ir18      =         0.25
ar2       oscil3    ir1, ir18, 2
ar4       =         (0.5 * ar2)
ar2       =         (0.5 + ar4)
ar4       =         (20.0 * ar2)
ar2       =         (25.0 + ar4)
ar4       bqrez     ar0, ir17, ar2, 2.0
ar5       balance   ar4, ar0
ar4       =         (ar3 * ar5)
ir27      =         0.8888888888888888
ir28      =         0.1
kr0       loopseg   ir27, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir11, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir12, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir28, \
                      ir2
kr1       portk     kr0, ir14
ar3       upsamp    kr1
ar6       =         (0.7 * ar3)
ir32      =         8.04
kr0       =         cpspch(ir32)
ar3       upsamp    kr0
ar7       =         (ar3 / 2.0)
ar8       bqrez     ar0, ar7, ar2, 2.0
ar2       balance   ar8, ar0
ar8       =         (ar6 * ar2)
ir38      =         400.0
ar2       buthp     ar8, ir38
ar6       =         (ar4 + ar2)
ar2       =         (ar3 / 3.0)
ir42      =         45.0
ar8       bqrez     ar0, ar2, ir42, 2.0
ar9       bqrez     ar8, ar2, ir42, 2.0
ar2       balance   ar9, ar0
kr1       =         (kr0 * 1.5)
ir47      =         0.6153846153846154
kr2       lpshold   ir47, ir2, 0.0, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, \
                      ir1, ir1, ir2, ir1, ir11, ir1, ir2, ir1, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, \
                      ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1
kr3       portk     kr2, ir14
kr2       =         (kr1 * kr3)
ir51      =         4.0
kr1       oscil3    ir1, ir51, 2
kr3       =         (0.5 * kr1)
kr1       =         (0.5 + kr3)
kr3       =         (kr2 * kr1)
ar8       moogladder ar2, kr3, ir12
ar2       =         (ar3 / 6.0)
ar9       bqrez     ar0, ar2, ir42, 2.0
ar10      bqrez     ar9, ar2, ir42, 2.0
ar2       balance   ar10, ar0
ar9       moogladder ar2, kr3, ir12
ar2       =         (0.5 * ar9)
ar9       =         (ar8 + ar2)
ar2       =         (ar3 / 4.0)
ar8       bqrez     ar0, ar2, ir42, 2.0
ar10      bqrez     ar8, ar2, ir42, 2.0
ar2       balance   ar10, ar0
ar8       moogladder ar2, kr3, ir12
ar2       =         (0.5 * ar8)
ar8       bqrez     ar0, ar7, ir42, 2.0
ar10      bqrez     ar8, ar7, ir42, 2.0
ar7       balance   ar10, ar0
ar8       moogladder ar7, kr3, ir12
ar7       =         (ar2 + ar8)
ar2       =         (0.5 * ar7)
ar7       =         (ar9 + ar2)
ar2       =         (ar3 / 1.5)
ar8       bqrez     ar0, ar2, ir42, 2.0
ar9       bqrez     ar8, ar2, ir42, 2.0
ar2       balance   ar9, ar0
ar8       moogladder ar2, kr3, ir12
ar2       =         (ar7 + ar8)
ir83      =         100.0
ar7       buthp     ar2, ir83
ir85      =         350.0
ar2       moogladder ar7, ir85, ir28
ar7       =         (ar6 + ar2)
ir88      =         30.0
ar6       buthp     ar7, ir88
ar7       =         (ar1 * ar6)
kr1       linseg    0.0, 140.0, 0.0, 10.0, 1.0, 35.0, 1.0, 5.0, 0.0, 1.0, 0.0
ar1       upsamp    kr1
kr1       vco2ft    ir11, 3
kr2       oscilikt  ir1, ir11, kr1
kr1       =         (0.5 * kr2)
kr2       =         (0.5 + kr1)
ar6       upsamp    kr2
ir96      =         5.0e-2
kr1       portk     kr2, ir96
ar8       upsamp    kr1
ar9       =         (1.0 - ar8)
ar10      =         (ar9 * ar4)
ir100     =         0.3
ir101     =         0.8
ir102     =         0.9
ir103     =         0.6
kr1       loopseg   ir1, ir2, 0.0, ir1, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir100, ir1, ir2, ir2, ir101, ir1, ir2, ir2, \
                      ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2, ir102, ir1, ir2, ir2, ir103, ir1, ir2, ir2
kr2       portk     kr1, ir14
ar4       upsamp    kr2
ar9       =         (0.5 * ar4)
ar4       =         (ar9 * ar5)
ar5       =         (ar8 * ar4)
ar4       =         (ar10 + ar5)
ar5       =         (ar4 + ar2)
ar2       buthp     ar5, ir88
ar4       =         (ar1 * ar2)
ar1       =         (ar7 + ar4)
kr1       linseg    1.0, 55.0, 1.0, 10.0, 0.0, 1.0, 0.0
ar2       upsamp    kr1
ir115     =         0.6666666666666666
kr1       loopseg   ir115, ir2, 0.0, ir1, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2
kr2       portk     kr1, ir14
ar4       upsamp    kr2
ar5       =         (0.6 * ar4)
ar4       =         (2.0 * ar3)
ir120     =         4.1666666666666664e-2
ir121     =         1.5
kr1       lpshold   ir120, ir2, 0.0, ir1, ir1, ir27, ir1, ir121, ir1, ir1, ir1
kr2       portk     kr1, ir14
ar7       upsamp    kr2
ar8       =         (ar4 * ar7)
ir125     =         25.0
ar4       bqrez     ar0, ar8, ir125, 2.0
ar9       bqrez     ar4, ar8, ir125, 2.0
ar4       bqrez     ar9, ar8, ir125, 2.0
ar8       balance   ar4, ar0
ar4       =         (ar5 * ar8)
kr1       loopseg   ir11, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, \
                      ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, \
                      ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2
kr2       portk     kr1, ir14
ar5       upsamp    kr2
ar8       =         (1.5 * ar5)
ar5       =         (ar3 * ar7)
ar7       bqrez     ar0, ar5, ir125, 2.0
ar9       bqrez     ar7, ar5, ir125, 2.0
ar7       bqrez     ar9, ar5, ir125, 2.0
ar5       balance   ar7, ar0
ar7       =         (ar8 * ar5)
ar8       =         (0.75 * ar7)
ir141     =         12000.0
ar9, ar10 reverbsc  ar7, ar7, ir102, ir141
ar7       =         (0.5 * ar9)
ar9       =         (0.5 * ar10)
ar10      =         (ar7 + ar9)
ar7       =         (0.25 * ar10)
ar9       =         (ar8 + ar7)
ar7       =         (ar4 + ar9)
ir151     =         0.16666666666666666
kr1       loopseg   ir151, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir11, ir2, ir2, ir1, ir12, \
                      ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, \
                      ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, \
                      ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2
kr2       portk     kr1, ir14
ar4       upsamp    kr2
ar8       =         (2.5 * ar4)
ar4       =         (ar8 * ar5)
ar5       =         (0.5 * ar4)
ar8, ar9  reverbsc  ar4, ar4, ir102, ir141
ar4       =         (0.5 * ar8)
ar8       =         (0.5 * ar9)
ar9       =         (ar4 + ar8)
ar4       =         (0.5 * ar9)
ar8       =         (ar5 + ar4)
kr1       =         (1.5 * kr0)
ar4       moogladder ar8, kr1, ir12
ar5       =         (ar7 + ar4)
ir168     =         6.25e-2
kr2       loopseg   ir168, ir2, 0.0, ir2, ir1, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir2, ir2
kr3       portk     kr2, ir14
ar4       upsamp    kr3
ar7       =         (2.0 * ar4)
kr2       linseg    0.0, 55.0, 1.0, 1.0, 1.0
ar4       upsamp    kr2
ar8       =         (1.0 - ar4)
ar9       oscil3    ir1, ir12, 2, 0.3
ar10      =         (0.5 * ar9)
ar9       =         (0.5 + ar10)
ar10      =         (ar8 * ar9)
ar8       =         (ar4 * 1.0)
ar4       =         (ar10 + ar8)
ar8       =         (ar7 * ar4)
kr2       linseg    0.0, 4.0, 0.0, 8.0, 1.5, 1.0, 1.5
ar4       upsamp    kr2
ar7       =         (ar8 * ar4)
kr2       lpshold   ir11, ir2, 0.0, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir1
kr3       portk     kr2, ir14
kr2       portk     kr3, ir28
ar4       upsamp    kr2
ar8       =         (ar3 * 4.0)
ar3       =         (1.0 * ar8)
kr2       =         (1.3333333333333333 * kr0)
ar9       oscil3    ir1, kr2, 2
ar10      =         (50.0 * ar9)
ar9       =         (ar3 + ar10)
ir192     =         156.0
ar3       bqrez     ar0, ar9, ir192, 2.0
ar11      bqrez     ar3, ar9, ir192, 2.0
ar3       balance   ar11, ar0
kr0       oscil3    ir1, ir28, 2
kr3       =         (0.5 * kr0)
kr4       =         (0.5 + kr3)
kr3       =         (kr2 * kr4)
kr2       =         (kr1 + kr3)
ar9       moogladder ar3, kr2, ir100
ar3       =         (ar4 * ar9)
ar9       =         (0.5 * ar3)
ar11, ar12 reverbsc  ar3, ar3, ir102, ir141
ar3       =         (0.5 * ar11)
ar11      =         (0.5 * ar12)
ar12      =         (ar3 + ar11)
ar3       =         (0.5 * ar12)
ar11      =         (ar9 + ar3)
ar3       =         (ar7 * ar11)
ar7       =         (ar5 + ar3)
ar3       =         (ar2 * ar7)
ar2       =         (ar1 + ar3)
kr1       linseg    0.0, 30.0, 0.0, 12.5, 1.0, 1.0, 1.0
ar1       upsamp    kr1
kr1       linseg    0.0, 55.0, 0.0, 20.0, 1.0, 55.0, 1.0, 10.0, 0.5, 10.0, 1.2, 1.0, 1.2
ar3       upsamp    kr1
ar5       =         (1.1 * ar3)
ar3       =         (ar5 * 2.0)
ar7       oscil3    ir1, ir28, 2, 0.2
ar9       =         (0.5 * ar7)
ar7       =         (0.5 + ar9)
ar9       =         (ar3 * ar7)
ar3       =         (ar9 * ar11)
ar7, ar9  pan2      ar3, ir11
ar3       =         (1.0 * ar7)
kr1       =         (550.0 * kr0)
kr0       =         (4200.0 + kr1)
kr1       =         (kr0 * 1.0)
ar7       moogladder ar3, kr1, ir28
ar3       =         (1.0 - ar6)
kr3       linseg    1.0, 55.0, 1.0, 20.0, 0.0, 45.0, 0.0, 20.0, 0.7, 1.0, 0.7
ar11      upsamp    kr3
kr3       linseg    1.0, 195.0, 1.0, 10.0, 0.0, 1.0, 0.0
ar12      upsamp    kr3
ar13      =         (ar11 * ar12)
ar11      =         (ar3 * ar13)
ar3       =         (ar11 * 0.3)
ir238     =         0.26
ar11      oscil3    ir1, ir238, 2, 0.1
ar12      =         (0.5 * ar11)
ar11      =         (0.5 + ar12)
ar12      =         (ar3 * ar11)
ar3       =         (0.25 * ar8)
ar14      =         (ar3 + ar10)
ar3       bqrez     ar0, ar14, ir192, 2.0
ar15      bqrez     ar3, ar14, ir192, 2.0
ar3       balance   ar15, ar0
ar14      moogladder ar3, kr2, ir100
ar3       =         (ar4 * ar14)
ar14      =         (0.5 * ar3)
ar15, ar16 reverbsc  ar3, ar3, ir102, ir141
ar3       =         (0.5 * ar15)
ar15      =         (0.5 * ar16)
ar16      =         (ar3 + ar15)
ar3       =         (0.5 * ar16)
ar15      =         (ar14 + ar3)
ar3       =         (ar12 * ar15)
ar12, ar14 pan2      ar3, ir2
ar3       =         (0.6 * ar12)
ar16, ar17 reverbsc  ar12, ar14, ir102, ir141
ar18      =         (ar12 + ar16)
ar12      =         (0.4 * ar18)
ar16      =         (ar3 + ar12)
kr3       =         (kr0 * 0.8)
ar3       moogladder ar16, kr3, ir28
ar12      =         (ar7 + ar3)
ar3       =         (ar6 * ar13)
ar6       =         (ar3 * 0.3)
ar3       =         (ar6 * ar11)
ar6       =         (ar3 * ar15)
ar3, ar7  pan2      ar6, ir1
ar6       =         (0.6 * ar3)
ar11, ar15 reverbsc  ar3, ar7, ir102, ir141
ar16      =         (ar3 + ar11)
ar3       =         (0.4 * ar16)
ar11      =         (ar6 + ar3)
ar3       moogladder ar11, kr3, ir28
ar6       =         (ar12 + ar3)
ar3       =         (ar13 * 0.63)
kr4       lpshold   ir10, ir2, 0.0, ir1, ir1, ir2, ir1, ir11, ir1, ir2, ir1, ir12, ir1, ir2, ir1, ir11, ir1, ir2, ir1
kr5       portk     kr4, ir14
ir290     =         1.0e-2
kr4       portk     kr5, ir290
ar11      upsamp    kr4
ar12      =         (ar3 * ar11)
ar3       oscil3    ir1, ir12, 2, 0.12
ar16      =         (0.5 * ar3)
ar3       =         (0.5 + ar16)
ar16      =         (ar12 * ar3)
ar3       =         (0.5 * ar8)
ar12      =         (ar3 + ar10)
ar3       bqrez     ar0, ar12, ir192, 2.0
ar18      bqrez     ar3, ar12, ir192, 2.0
ar3       balance   ar18, ar0
ar12      moogladder ar3, kr2, ir100
ar3       =         (ar4 * ar12)
ar12      =         (0.5 * ar3)
ar18, ar19 reverbsc  ar3, ar3, ir102, ir141
ar3       =         (0.5 * ar18)
ar18      =         (0.5 * ar19)
ar19      =         (ar3 + ar18)
ar3       =         (0.5 * ar19)
ar18      =         (ar12 + ar3)
ar3       =         (ar16 * ar18)
ar12, ar16 pan2      ar3, ir18
ar3       =         (0.7 * ar12)
ar18, ar19 reverbsc  ar12, ar16, ir102, ir141
ar20      =         (ar12 + ar18)
ar12      =         (0.3 * ar20)
ar18      =         (ar3 + ar12)
kr4       =         (kr0 * 0.85)
ar3       moogladder ar18, kr4, ir28
ar12      =         (ar6 + ar3)
ar3       =         (ar13 * 1.3)
ar6       =         (ar3 * ar11)
ar3       oscil3    ir1, ir11, 2, 0.15
ar11      =         (0.5 * ar3)
ar3       =         (0.5 + ar11)
ar11      =         (ar6 * ar3)
ar3       =         (1.5 * ar8)
ar6       =         (ar3 + ar10)
ar3       bqrez     ar0, ar6, ir192, 2.0
ar13      bqrez     ar3, ar6, ir192, 2.0
ar3       balance   ar13, ar0
ar6       moogladder ar3, kr2, ir100
ar3       =         (ar4 * ar6)
ar6       =         (0.5 * ar3)
ar13, ar18 reverbsc  ar3, ar3, ir102, ir141
ar3       =         (0.5 * ar13)
ar13      =         (0.5 * ar18)
ar18      =         (ar3 + ar13)
ar3       =         (0.5 * ar18)
ar13      =         (ar6 + ar3)
ar3       =         (ar11 * ar13)
ir349     =         0.75
ar6, ar11 pan2      ar3, ir349
ar3       =         (0.7 * ar6)
ar13, ar18 reverbsc  ar6, ar11, ir102, ir141
ar20      =         (ar6 + ar13)
ar6       =         (0.3 * ar20)
ar13      =         (ar3 + ar6)
ar3       moogladder ar13, kr4, ir28
ar6       =         (ar12 + ar3)
ar3       =         (ar5 * 1.0)
ir362     =         0.35
ar12      oscil3    ir1, ir362, 2, 0.1
ar13      =         (0.5 * ar12)
ar12      =         (0.5 + ar13)
ar13      =         (ar3 * ar12)
ar3       =         (0.75 * ar8)
ar12      =         (ar3 + ar10)
ar3       bqrez     ar0, ar12, ir192, 2.0
ar20      bqrez     ar3, ar12, ir192, 2.0
ar3       balance   ar20, ar0
ar12      moogladder ar3, kr2, ir100
ar3       =         (ar4 * ar12)
ar12      =         (0.5 * ar3)
ar20, ar21 reverbsc  ar3, ar3, ir102, ir141
ar3       =         (0.5 * ar20)
ar20      =         (0.5 * ar21)
ar21      =         (ar3 + ar20)
ar3       =         (0.5 * ar21)
ar20      =         (ar12 + ar3)
ar3       =         (ar13 * ar20)
ar12, ar13 pan2      ar3, ir103
ar3       =         (0.5 * ar12)
ar20, ar21 reverbsc  ar12, ar13, ir102, ir141
ar22      =         (ar12 + ar20)
ar12      =         (0.5 * ar22)
ar20      =         (ar3 + ar12)
kr5       =         (kr0 * 0.75)
ar3       moogladder ar20, kr5, ir28
ar12      =         (ar6 + ar3)
ir396     =         8.0
ar3       oscil3    ir1, ir396, 2
ar6       =         (0.5 * ar3)
ar3       =         (0.5 + ar6)
ir400     =         0.1111111111111111
kr6       loopseg   ir400, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, \
                      ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, \
                      ir2
kr7       portk     kr6, ir14
ar6       upsamp    kr7
ar20      =         (ar3 * ar6)
ar6       =         (ar5 * ar20)
ar20      =         (ar6 * 1.6)
ir406     =         0.72
ar6       oscil3    ir1, ir406, 2, 0.17
ar22      =         (0.5 * ar6)
ar6       =         (0.5 + ar22)
ar22      =         (ar20 * ar6)
ar20      =         (1.25 * ar8)
ar23      =         (ar20 + ar10)
ar20      bqrez     ar0, ar23, ir192, 2.0
ar24      bqrez     ar20, ar23, ir192, 2.0
ar20      balance   ar24, ar0
ar23      moogladder ar20, kr2, ir100
ar20      =         (ar4 * ar23)
ar23      =         (0.5 * ar20)
ar24, ar25 reverbsc  ar20, ar20, ir102, ir141
ar20      =         (0.5 * ar24)
ar24      =         (0.5 * ar25)
ar25      =         (ar20 + ar24)
ar20      =         (0.5 * ar25)
ar24      =         (ar23 + ar20)
ar20      =         (ar22 * ar24)
ir428     =         0.4
ar22, ar23 pan2      ar20, ir428
ar20      =         (0.5 * ar22)
ar25, ar26 reverbsc  ar22, ar23, ir102, ir141
ar27      =         (ar22 + ar25)
ar22      =         (0.5 * ar27)
ar25      =         (ar20 + ar22)
ar20      moogladder ar25, kr5, ir28
ar22      =         (ar12 + ar20)
ir440     =         9.090909090909091e-2
kr6       loopseg   ir440, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, \
                      ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2
kr7       portk     kr6, ir14
ar12      upsamp    kr7
ar20      =         (ar3 * ar12)
ar12      =         (ar5 * ar20)
ar20      =         (ar12 * 1.7)
ir446     =         0.42
ar12      oscil3    ir1, ir446, 2, 0.21
ar25      =         (0.5 * ar12)
ar12      =         (0.5 + ar25)
ar25      =         (ar20 * ar12)
ar12      =         (1.75 * ar8)
ar8       =         (ar12 + ar10)
ar10      bqrez     ar0, ar8, ir192, 2.0
ar12      bqrez     ar10, ar8, ir192, 2.0
ar8       balance   ar12, ar0
ar0       moogladder ar8, kr2, ir100
ar8       =         (ar4 * ar0)
ar0       =         (0.5 * ar8)
ar4, ar10 reverbsc  ar8, ar8, ir102, ir141
ar8       =         (0.5 * ar4)
ar4       =         (0.5 * ar10)
ar10      =         (ar8 + ar4)
ar4       =         (0.5 * ar10)
ar8       =         (ar0 + ar4)
ar0       =         (ar25 * ar8)
ar4, ar10 pan2      ar0, ir101
ar0       =         (0.25 * ar4)
ar12, ar20 reverbsc  ar4, ar10, ir102, ir141
ar25      =         (ar4 + ar12)
ar4       =         (0.75 * ar25)
ar12      =         (ar0 + ar4)
kr2       =         (kr0 * 0.625)
ar0       moogladder ar12, kr2, ir28
ar4       =         (ar22 + ar0)
ir480     =         0.18181818181818182
kr6       loopseg   ir480, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, \
                      ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2
kr7       portk     kr6, ir14
ar0       upsamp    kr7
ar12      =         (ar3 * ar0)
ar0       =         (ar5 * ar12)
ar12      =         (ar0 * 1.5)
ar0       =         (ar12 * ar6)
ar6       =         (ar0 * ar24)
ar0, ar12 pan2      ar6, ir100
ar6       =         (0.25 * ar0)
ar22, ar24 reverbsc  ar0, ar12, ir102, ir141
ar25      =         (ar0 + ar22)
ar0       =         (0.75 * ar25)
ar22      =         (ar6 + ar0)
ar0       moogladder ar22, kr2, ir28
ar6       =         (ar4 + ar0)
kr6       loopseg   ir440, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, \
                      ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, \
                      ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2
kr7       portk     kr6, ir14
ar0       upsamp    kr7
ar4       =         (ar3 * ar0)
ar0       =         (ar5 * ar4)
ar3       =         (ar0 * 1.6)
ir504     =         0.12
ar0       oscil3    ir1, ir504, 2, 0.11
ar4       =         (0.5 * ar0)
ar0       =         (0.5 + ar4)
ar4       =         (ar3 * ar0)
ar0       =         (ar4 * ar8)
ir510     =         0.7
ar3, ar4  pan2      ar0, ir510
ar0       =         (0.15000000000000002 * ar3)
ar5, ar8  reverbsc  ar3, ar4, ir102, ir141
ar22      =         (ar3 + ar5)
ar3       =         (0.85 * ar22)
ar5       =         (ar0 + ar3)
kr6       =         (kr0 * 0.575)
ar0       moogladder ar5, kr6, ir28
ar3       =         (ar6 + ar0)
ar0       =         (0.65 * ar3)
ar5       =         (1.0 * ar9)
ar6       moogladder ar5, kr1, ir28
ar5       =         (0.6 * ar14)
ar9       =         (ar14 + ar17)
ar14      =         (0.4 * ar9)
ar9       =         (ar5 + ar14)
ar5       moogladder ar9, kr3, ir28
ar9       =         (ar6 + ar5)
ar5       =         (0.6 * ar7)
ar6       =         (ar7 + ar15)
ar7       =         (0.4 * ar6)
ar6       =         (ar5 + ar7)
ar5       moogladder ar6, kr3, ir28
ar6       =         (ar9 + ar5)
ar5       =         (0.7 * ar16)
ar7       =         (ar16 + ar19)
ar9       =         (0.3 * ar7)
ar7       =         (ar5 + ar9)
ar5       moogladder ar7, kr4, ir28
ar7       =         (ar6 + ar5)
ar5       =         (0.7 * ar11)
ar6       =         (ar11 + ar18)
ar9       =         (0.3 * ar6)
ar6       =         (ar5 + ar9)
ar5       moogladder ar6, kr4, ir28
ar6       =         (ar7 + ar5)
ar5       =         (0.5 * ar13)
ar7       =         (ar13 + ar21)
ar9       =         (0.5 * ar7)
ar7       =         (ar5 + ar9)
ar5       moogladder ar7, kr5, ir28
ar7       =         (ar6 + ar5)
ar5       =         (0.5 * ar23)
ar6       =         (ar23 + ar26)
ar9       =         (0.5 * ar6)
ar6       =         (ar5 + ar9)
ar5       moogladder ar6, kr5, ir28
ar6       =         (ar7 + ar5)
ar5       =         (0.25 * ar10)
ar7       =         (ar10 + ar20)
ar9       =         (0.75 * ar7)
ar7       =         (ar5 + ar9)
ar5       moogladder ar7, kr2, ir28
ar7       =         (ar6 + ar5)
ar5       =         (0.25 * ar12)
ar6       =         (ar12 + ar24)
ar9       =         (0.75 * ar6)
ar6       =         (ar5 + ar9)
ar5       moogladder ar6, kr2, ir28
ar6       =         (ar7 + ar5)
ar5       =         (0.15000000000000002 * ar4)
ar7       =         (ar4 + ar8)
ar4       =         (0.85 * ar7)
ar7       =         (ar5 + ar4)
ar4       moogladder ar7, kr6, ir28
ar5       =         (ar6 + ar4)
ir590     =         0.99
ar4, ar6  reverbsc  ar3, ar5, ir590, ir141
ar7       =         (ar3 + ar4)
ar3       =         (0.35 * ar7)
ar4       =         (ar0 + ar3)
ar0       =         (ar1 * ar4)
ar3       =         (ar2 + ar0)
ir598     =         35.0
ar0       buthp     ar3, ir598
ar3       =         (1.2 * ar0)
ar0       clip      ar3, 0.0, 0dbfs
ar3       =         (ar0 * 0.8)
arl0      =         ar3
ar0       =         (0.65 * ar5)
ar3       =         (ar5 + ar6)
ar4       =         (0.35 * ar3)
ar3       =         (ar0 + ar4)
ar0       =         (ar1 * ar3)
ar1       =         (ar2 + ar0)
ar0       buthp     ar1, ir598
ar1       =         (1.2 * ar0)
ar0       clip      ar1, 0.0, 0dbfs
ar1       =         (ar0 * 0.8)
arl1      =         ar1
ar0       =         arl0
ar1       =         arl1
          outs      ar0, ar1
          endin
</CsInstruments>
<CsScore>
f 0 180
f 2 0 8192 10 1.0

i 21 0.0 -1.0
i 20 0.0 -1.0
i 18 0.0 -1.0
</CsScore>
</CsoundSynthesizer>
