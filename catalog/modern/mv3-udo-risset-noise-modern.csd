<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-risset-noise-modern.csd: Risset's Noise Band as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// RissNoise-Udo by Giorgio Zucco

opcode RissNoise(iveloc:i, note:k):a

  gtemp1@global:i = ftgen(0, 0, 8192, 10, 1)
  gtemp2@global:i = ftgen(0, 0, 8192, 7, -1, 8192, 1)
  gtemp3@global:i = ftgen(0, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
  gtemp4@global:i = ftgen(0, 0, 8192, 21, 1)

  env:k = linsegr:k(0, 0.01, iveloc, 1, iveloc, 2, iveloc * 0.2, 0.25, 0)
  osc:a = poscil:a(env, 440, gtemp4)
  env = expon:k(2, 1, 0.01)
  osc2:a = butterbp(osc, note, note * env)
  osc2 = butterbp(osc2, note, note * env)
  osc = balance(osc2, osc)
  osc = osc * 0.7
  xout osc

endop

instr 1
  level:i = 22000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = RissNoise(level, freq)

  outs a1 / 48907, a1 / 48907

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
