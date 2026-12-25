<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-loop-modern.csd: Chowning Loop
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

opcode CHOWLoop(amp:k, freq:k, func:i):a

  gtemp1@global:i = ftgen(0, 0, 513, 5, 0.7, 16, 0.8, 48, 1, 64, 0.8, 128, 0.2, 256, 0.001)

  gtemp2@global:i = ftgen(0, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0)

  gate:k = linenr:k(amp, 0, 0.2, 0.01)
  i1:i = 1 / 0.2
  dev1:i = 0 * 110
  dev2:i = (25 - 0) * 110
  mpcar:a = poscil:a(1, i1, gtemp1)
  mpmod:a = poscil:a(dev2, i1, gtemp2)
  mod:a = oscili:a(mpmod + dev1, freq * 1, func)
  sig:a = oscili:a(mpcar, freq + mod, func)

  xout sig * gate

endop

instr 1
  amp:i = 3000 * p5 / 127

  freq:i = cpsmidinn(p4)

  a1:a = CHOWLoop(amp, freq, 1)

  outs a1 / 9930, a1 / 9930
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
