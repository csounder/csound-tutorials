<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-akbari-pvs-ratios-modern.csd: Scale One Spectrum by Many Ratios
// David Akbari. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gfn1@global:i = ftgen(1, 0, 16384, 10, 1, 0.5, 0.333333, 0.25, 0.2, 0.166667, 0.142857, 0.125, 0.111111, 0.1, 0.090909, 0.083333, 0.076923)

instr 1  // pvscale freq ratio test

  // init

  scl:i = p4

  // synth

  a1:a = oscili:a(4200, 440, 1)
  a2:a = oscili:a(4200, 440, 1)

  env:k = expon:k(1, p3, 0.1)

  a1 = a1 * env
  a2 = a2 * env

  f1:f = pvsanal(a1, 1024, 256, 1024, 1)
  f2:f = pvsanal(a2, 1024, 256, 1024, 1)

  fscl:f = pvscale(f1, scl)
  fscr:f = pvscale(f2, scl)

  a3:a = pvsynth(fscl)
  a4:a = pvsynth(fscr)

  outs a3 / 6302, a4 / 6302

endin
</CsInstruments>
<CsScore>
// going up

i 1 0 3 1.000000  // original
s

i 1 0 3 1.059463  // +1 semi
s

i 1 0 3 1.122462  // +2 semi
s

i 1 0 3 1.189207  // +3 semi
s

i 1 0 3 1.259921  // +4 semi
s

i 1 0 3 1.334839  // +5 semi
s

i 1 0 3 1.414213  // +6 semi
s

i 1 0 3 1.498307  // +7 semi
s

i 1 0 3 1.587401  // +8 semi
s

i 1 0 3 1.681792  // +9 semi
s

i 1 0 3 1.781797  // +10 semi
s

i 1 0 3 1.887748  // +11 semi
s

i 1 0 3 2.000000  // +12 semi
s

// coming down

i 1 0 3 1
</CsScore>
</CsoundSynthesizer>
