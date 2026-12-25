<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-glass-modern.csd: Chowning Glass
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 2, 3, 1, 1)

opcode CHOWglass(amp:k, note:k, func:i):a

  gate:k = linenr:k(amp, 0, 0.2, 0.01)
  mfreq:i = 1.4 * 200
  mmax:i = 10 * mfreq
  menv:k = linseg:k(1, 5 / 6, 0, 5 - (5 / 6), 0)
  oenv:k = expseg:k(0.8, 5 / 6, 1, 5 - (5 / 6), 0.01)
  mod:a = poscil:a(menv * mmax, 1.414 * note, func)
  aout:a = poscil:a(oenv * 1, note + mod, func)

  xout aout * gate

endop

// Csd basic

instr 1

  iampmidi:i = 10000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWglass(iampmidi, freq, 1)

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
