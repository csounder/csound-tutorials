<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-controllers-many-modern.csd: Many Controllers, Many Notes
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gCos@global:i = ftgen(0, 0, 2^12, 11, 1) // a cosine wave

instr 1
  Num:i = p4                             // read in midi note number
  Amp:i = 0.1 * p5 / 127                 // read in note velocity - range 0 to 0.2
  kVol:k = 1                             // controller 1, 0 to 1
  PortTime:k = linseg:k(0, 0.001, 0.01)  // create a value that quickly ramps up to 0.01
  kVol = portk(kVol, PortTime)           // create filtered version of kVol
  aVol:a = interp(kVol)                  // create an a-rate version of kVol.
  Range:i = 2                            // pitch bend range in semitones
  iMin:i = 0                             // equilibrium position
  PchBnd:k = 0                           // pitch bend in semitones (range -2 to 2)
  PchBnd = portk(PchBnd, PortTime)       // create a filtered version of kPchBnd
  Env:a = linsegr:a(0, 0.005, 1, 0.1, 0) // amplitude envelope with release stage
  Mul:k init 0                           // read in aftertouch
  Mul = portk(Mul, PortTime)             // create a filtered version of kMul
  // create an audio signal using the 'gbuzz' additive synthesis opcode
  Sig:a = gbuzz(Amp * aVol * Env, cpsmidinn(Num + PchBnd), 70, 0, Mul, gCos)
  outall Sig * 6.3                       // audio to output
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
