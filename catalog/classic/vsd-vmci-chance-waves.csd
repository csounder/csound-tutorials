<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-chance-waves.csd: VMCI: Chance Chooses the Wave
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; every note takes one of twenty waves by chance: ten for the low keys, ten for the others
kdet      init      12  ; Detuning, 0 to 50
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * .12
iofs      =         (p4 < 50 ? 11 : 1)
ifn       =         int(rnd(9.5) + iofs)
ipan      =         rnd(1)
kmp       linsegr   0, .003, iamp, 1, iamp*.2, 10, iamp*.2, .1, 0
amp       interp    kmp
a1        oscili    amp, icps, ifn
a2        oscili    amp, icps*(1 + .0017*kdet), ifn
a3        oscili    amp, icps*(1 + .003*kdet), ifn
a4        oscili    amp, icps*(1 + .00441*kdet), ifn
a5        =         a1 + a2 + a3 + a4
          outs      a5*sqrt(ipan), a5*sqrt(1 - ipan)
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 10 1 0 .6 0 .3 0 .2
f 3 0 1024 10 0 0 0 1 1 1
f 4 0 1024 10 1 .5 .2 .1 .05 .02
f 5 0 1024 10 1 0 .2 0 .1
f 6 0 1024 10 1 1
f 7 0 1024 10 0 0 1 0 1 1
f 8 0 1024 10 0 0 0 1 1 1
f 9 0 1024 10 0 1 0 .5 .4
f 10 0 1024 10 1 0 0 0 0 .3 .1
f 11 0 1024 10 1 0 .3 0 .1 0 .1
f 12 0 1024 10 1 0 .6 0 .3 0 .2 0 .1 0 0 0 .1 0 .1 0 0 .1 0 0 .1 0 0 .1 0 0 0 .1 0 0.1
f 13 0 1024 10 0 0 0 1 1 1 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 .1 0 0 0 .1 0 0 .1
f 14 0 1024 10 1 .5 .2 .1 .05 .02 0 0 0 .1 0 .1 0 0 .1 0 0 .1 0 0 .1 0 0 0 .1 0 0.1
f 15 0 1024 10 1 0 .2 0 .1 0 0 0 .1 0 .1 0 0 .1 0 0 .1 0 0 .1 0 0 0 .1 0 0.1
f 16 0 1024 10 1 1 0 0 0 .1 0 .1 0 0 .1 0 0 .1 0 0 .1 0 0 0 .1 0 0.1
f 17 0 1024 10 0 0 1 0 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0 0 0 0.1
f 18 0 1024 10 0 0 0 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0
    0.1
f 19 0 1024 10 0 1 0 .5 .4 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0 0 0.1
f 20 0 1024 10 1 0 0 0 0 .3 .1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0 0 0.1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0    1.2 36 70
i 1 0.4  1.2 60 83
i 1 0.8  1.2 64 96
i 1 1.2  1.2 67 109
i 1 1.6  1.2 43 82
i 1 2    1.2 72 95
i 1 2.4  1.2 65 108
i 1 2.8  1.2 69 81
i 1 3.2  1.2 48 94
i 1 3.6  1.2 60 107
i 1 4    1.2 63 80
i 1 4.4  1.2 67 93
i 1 4.8  1.2 41 106
i 1 5.2  1.2 75 79
i 1 5.6  1.2 68 92
i 1 6    1.2 72 105
i 1 6.4  1.2 36 78
i 1 6.8  1.2 64 91
i 1 7.2  1.2 67 104
i 1 7.6  1.2 79 77
i 1 8    1.2 43 90
i 1 8.4  1.2 62 103
i 1 8.8  1.2 65 76
i 1 9.2  1.2 71 89
i 1 9.6  1.2 36 102
i 1 10   1.2 60 75
i 1 10.4 1.2 64 88
i 1 10.8 1.2 72 101
e
</CsScore>
</CsoundSynthesizer>
