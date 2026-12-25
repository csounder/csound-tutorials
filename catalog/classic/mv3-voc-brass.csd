<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-voc-brass.csd: A Brass that Talks
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ilookvol  =         1
ip7       =         12
ival1     table     ilookvol, 2
ival2     table     ilookvol, 3
ival3     table     ilookvol, 4
ipitch    =         cpsmidinn(p4)
aseg      linseg    0, 10/2, 10, 10, 0
asig1     buzz      10000, ipitch + aseg, (sr/2/ipitch), 1
asig2     oscili    10000, ipitch + aseg, 1
asig      =         asig1 + asig2
afilt1    reson     asig, ival1, ival1/ip7, 1
afilt2    reson     asig, ival2, ival2/ip7, 1
afilt3    reson     asig, ival3, ival3/ip7, 1
afilt4    reson     afilt1, ival1, ival1/ip7, 1
afilt5    reson     afilt2, ival2, ival2/ip7, 1
afilt6    reson     afilt3, ival3, ival3/ip7, 1
afilt7    reson     afilt4, ival1, ival1/ip7, 1
afilt8    reson     afilt5, ival2, ival2/ip7, 1
afilt9    reson     afilt6, ival3, ival3/ip7, 1
aoutsig   =         afilt7 + afilt8 + afilt9
asigout   balance   aoutsig, asig2
asigenv   linen     asigout, .2, 10, .2
imax      =         1*p5/127
kgate     linenr    imax, 0, .5, .01
          outs      (asigenv * kgate)/42556, (asigenv * kgate)/42556
          endin

          instr     2
ipitch    =         cpsmidinn(p4)
asaw      oscili    8000, ipitch, 6
ksweep    expseg    20, .070, 22050, .3, 2000, 3, 200, 2, 100
afilt     reson     asaw, 0, ksweep, 1
apole     reson     afilt, 0, ksweep, 1

imax      =         1*p5/127
kgate     linenr    imax, 0, .5, .01
          outs      (apole*kgate)/42556, (apole*kgate)/42556
          endin
</CsInstruments>
<CsScore>
f 1 0.0 8192 10 1
f 2 0.0 16 -2 270 390 530 660 730 570 440 300 640 490
f 3 0.0 16 -2 1990 1840 1720 1090 1840 1020 870 1190 1350
f 4 0.0 16 -2 3010 2550 2480 2410 2440 2410 2240 2240 2390 1690
f 5 0.0 512 10 1 .5 .25 .125 .0625 .03125 .015625 .0078125

f 6 0 32768 10 1 .5 .3333 0.25 0.25 0.1666 0.1428 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.071428
    0.06666 0.0625 0.058823 0.055555 0.052631 0.05 0.047619 0.045454 0.043478 0.041666 0.04 0.038461
    0.037037 0.035714 0.034482 0.033333 0.032258 0.03125 0.030303 0.029411 0.028571 0.027777
    0.027027 0.026315 0.025641 0.025 0.024390 0.023809 0.023255 0.022727 0.022222 0.021739 0.021276
    0.020833 0.020408 0.02

f 100 0 128 7 0 128 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
