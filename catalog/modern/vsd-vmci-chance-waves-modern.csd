<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vmci-chance-waves-modern.csd: VMCI: Chance Chooses the Wave
// Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 1, 0, .6, 0, .3, 0, .2)
Tab3@global:i = ftgen(3, 0, 1024, 10, 0, 0, 0, 1, 1, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 1, .5, .2, .1, .05, .02)
Tab5@global:i = ftgen(5, 0, 1024, 10, 1, 0, .2, 0, .1)
Tab6@global:i = ftgen(6, 0, 1024, 10, 1, 1)
Tab7@global:i = ftgen(7, 0, 1024, 10, 0, 0, 1, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 1024, 10, 0, 0, 0, 1, 1, 1)
Tab9@global:i = ftgen(9, 0, 1024, 10, 0, 1, 0, .5, .4)
Tab10@global:i = ftgen(10, 0, 1024, 10, 1, 0, 0, 0, 0, .3, .1)
Tab11@global:i = ftgen(11, 0, 1024, 10, 1, 0, .3, 0, .1, 0, .1)
Tab12@global:i = ftgen(12, 0, 1024, 10, 1, 0, .6, 0, .3, 0, .2, 0, .1, 0, 0, 0, .1, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0.1)
Tab13@global:i = ftgen(13, 0, 1024, 10, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0, .1)
Tab14@global:i = ftgen(14, 0, 1024, 10, 1, .5, .2, .1, .05, .02, 0, 0, 0, .1, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0.1)
Tab15@global:i = ftgen(15, 0, 1024, 10, 1, 0, .2, 0, .1, 0, 0, 0, .1, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0.1)
Tab16@global:i = ftgen(16, 0, 1024, 10, 1, 1, 0, 0, 0, .1, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, .1, 0, 0, 0, .1, 0, 0.1)
Tab17@global:i = ftgen(17, 0, 1024, 10, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .1, 0, 0, 0, .1, 0, 0, 0, 0.1)
Tab19@global:i = ftgen(19, 0, 1024, 10, 0, 1, 0, .5, .4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .1, 0, 0, 0, .1, 0, 0, 0.1)

instr 1          // every note takes one of twenty waves by chance: ten for the low keys, ten for the others
  det:k init 12  // Detuning, 0 to 50
  cps:i = cpsmidinn(p4)
  iamp:i = p5 / 127 * 0.12
  ofs:i = (p4 < 50 ? 11 : 1)
  ifn:i = int(rnd(9.5) + ofs)
  ipan:i = rnd(1)
  kmp:k = linsegr:k(0, 0.003, iamp, 1, iamp * 0.2, 10, iamp * 0.2, 0.1, 0)
  amp:a = interp(kmp)
  a1:a = oscili:a(amp, cps, ifn)
  a2:a = oscili:a(amp, cps * (1 + 0.0017 * det), ifn)
  a3:a = oscili:a(amp, cps * (1 + 0.003 * det), ifn)
  a4:a = oscili:a(amp, cps * (1 + 0.00441 * det), ifn)
  a5:a = a1 + a2 + a3 + a4
  outs a5 * sqrt(ipan), a5 * sqrt(1 - ipan)
endin
</CsInstruments>
<CsScore>
f 18 0 1024 10 0 0 0 1 1 1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0
    0.1
f 20 0 1024 10 1 0 0 0 0 .3 .1 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 .1 0 0 0 .1 0 0 0.1
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
