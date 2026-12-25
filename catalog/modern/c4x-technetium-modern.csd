<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-technetium-modern.csd: Technetium
// Trev Wignall. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)

grvb@global:a init 0

instr 120

  koct:i = 2                          // Range of 1 octave, that's plenty. I tried getting it to work on pitch bend wheel by using mathematical expressions but I wasn't able to figure out on that worked. I did have some idea of how to do it, but wasn't quite sure what I was actually doing...
  fratio:k init 1 + (koct - (1)) * 0  // controller 1, 1 to ikoct
  frq:i = cpsmidinn(p4)
  fun:i = 1
  car:i = 0.5
  mod:i = 1.333
  mindex:i = 0.75

  // cable     LFO amp   freq    type  I need to figure out how to scale this LFO such that it doesn't change with range.
  klfo:k = lfo:k(7.5, 6)

  // pseudo random panning with different values each time. (Seed value) The next step is constructing an equal power pan, and putting a 1 pole LP over this to smooth out the changes in the panning itself. But for now, enjoy tweaking the rate of panning!
  speed:k init 5.25                   // controller 2, .5 to 10
  rndpn:k = randh:k(1, speed, 10)

  // I might switch these foscils out for something else. They get rather dirty outside of a range of two octaves.
  // Connection    Type    Amp       Freq                     Car Freq     Mod Freq     Mod Index   Function
  sig3:a = foscil(0.0522, frq * fratio * 0.995 + (klfo + 0.5), car, mod, mindex, fun)

  sig2:a = foscil(0.0522, frq * fratio * 1.005 + (klfo + 0.5), car, mod, mindex, fun)

  sig1:a = foscil(0.0522, frq * fratio + klfo, car, mod, mindex, fun)

  // MIDI Gate Type  Start  Rise  Sus  Decay  Finish
  mgate:k = linsegr:k(0, 0.01, 1, 0.01, 0)

  mix:a = sig1 + sig2 + sig3
  // (1- Trick)
  outs mix * rndpn * mgate, mix * (1 - rndpn) * mgate

  grvb = grvb + (mix * 0.5)

endin

// Space
instr 999

  dur:i = 5
  fblvl:i = 0.91
  fco:i = 5000

  rvbL:a, rvbR:a reverbsc grvb, grvb, fblvl, fco
  outs rvbL, rvbR

  grvb = 0

endin
</CsInstruments>
<CsScore>
i 999 0 14

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 120 0   0.66 48 100
i 120 0.6 0.66 55 80
i 120 1.2 0.66 60 90
i 120 1.8 0.66 63 85
i 120 2.4 0.66 67 95
i 120 3   0.66 72 110
i 120 3.6 0.66 70 90
i 120 4.2 1.32 67 80
i 120 5.4 3    48 85
i 120 5.4 3    60 85
i 120 5.4 3    63 85
i 120 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
