<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-moog-keys-modern.csd: Moog Filter on a Sawtooth
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  cps:i = cpsmidinn(p4)
  rez:k init 0.45  // controller 16, .8 to .1
  fco:k init 2050  // controller 17, 100 to 4000

  amp:i = 0.305
  pulse1:a = buzz(1, cps, sr / 2 / cps, 1)
  saw:a = integ:a(pulse1)
  ax:a = saw - 0.5
  ayn:a = moogvcf(ax, fco, rez)
  outs ayn * amp, ayn * amp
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
