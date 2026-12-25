<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-perc-modern.csd: Chowning Percussion
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 2, 3, 1, 1)
Tab3@global:i = ftgen(3, 0, 4096, 7, 0, 512, 1, 512, 0, 512, 1, 1024, -1, 512, 0, 512, -1, 512, 0)

opcode CHOWPerc(amp:k, cps:k, func:i):a

  keg:k = expseg:k(0.001, 0.01, 1, 0.1, 0.8, 999, 0.001)
  keg = linenr:k(keg * amp, 0.01, 0.333, 0.05)
  meg:k = expseg:k(0.001, 0.01, 12000 / 1000, 0.25, 0.2, 999, 0.001)
  a1:a = foscili(keg, cps, 1, 1.4, meg, 1)
  xout a1
endop

instr 1

  iampmidi:i = 9000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWPerc(iampmidi, freq, 1)
  outs a1 / 32768, a1 / 32768
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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
e
</CsScore>
</CsoundSynthesizer>
