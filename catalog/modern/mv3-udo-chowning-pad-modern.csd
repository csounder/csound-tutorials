<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-pad-modern.csd: Chowning Pad
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 2, 3, 1, 1)
Tab3@global:i = ftgen(3, 0, 4096, 7, 0, 512, 1, 512, 0, 512, 1, 1024, -1, 512, 0, 512, -1, 512, 0)

opcode CHOWPad(amp:k, note:k, filter:i, func:i):a

  gtemp1@global:i = ftgen(0, 0, 4096, 10, 1)

  amp2:k = linenr:k(amp, 0.2, 2, 0.01)
  op1:a = foscil(amp2, 1, note, note, 2, func)
  op2:a = foscil(amp2, 1, note + 2, note + 2, 2, func)
  op3:a = foscil(amp2, 1, note - 2, note - 2, 2, func)
  ouf:a = op1 + op2 + op3
  frs:k = oscil:k(200, 0.2, gtemp1)
  kfr:k = frs + 500
  oul:a = tone(ouf, kfr)
  our:a = reson(ouf, kfr * 4, filter)
  aout:a = (our / 3 + oul) / 20
  xout aout
endop

// Csd basic

instr 1

  iampmidi:i = 12000 * p5 / 127
  freq:i = cpsmidinn(p4)
  klfo:k = oscil:k(8, 1, 2, -1)
  a1:a = CHOWPad(iampmidi, freq + klfo, 100, 3)
  outs a1 / 64251, a1 / 64251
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
