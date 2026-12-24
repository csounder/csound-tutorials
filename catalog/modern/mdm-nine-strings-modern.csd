<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-nine-strings-modern.csd: Nine Strings for One Key
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvb@global:a init 0

instr 1                // Pluck9

  icps:i = cpsmidinn(p4)
  amp:i = 0.244 * p5 / 127
  vol:k init 0.787402  // controller 7, 0 to 1
  kcps:k init 0        // controller 73, 0 to 40
  a1:a = pluck(amp, icps, icps * 1.1, 0, 1)
  a2:a = pluck(amp, (icps * 1.01) + kcps, icps, 0, 1)
  a3:a = pluck(amp, (icps * 0.989) - kcps, icps, 0, 1)
  a4:a = pluck(amp, icps * 0.99, icps * 0.95, 0, 1)
  a5:a = pluck(amp, (icps * 2.01) + kcps, icps * 0.99, 0, 1)
  a6:a = pluck(amp, (icps * 1.99) - kcps, icps * 0.98, 0, 1)
  a7:a = pluck(amp, icps * 0.501, icps * 0.495, 0, 1)
  a8:a = pluck(amp, (icps * 2.1) + kcps, icps * 1.99, 0, 1)
  a9:a = pluck(amp, (icps * 3.89) - kcps, icps * 1.98, 0, 1)
  mix:a = a1 + (a2 * 0.78) + (a3 * 0.67) + a4 + (a5 * 0.79) + (a6 * 0.83) + a7 + a8 * 0.6 + a9 * 0.57
  env:k = madsr:k(0.1, 0.01, 0.8, 2)
  mix = mix * env * vol
  grvb = grvb + mix * 0.23
  outs mix, mix

endin

instr 2                // Reverb

  rev:a = nreverb(grvb, 2.1, 0.01)
  outs rev, rev
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 2 0 14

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
</CsScore>
</CsoundSynthesizer>
