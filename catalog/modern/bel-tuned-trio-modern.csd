<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-tuned-trio-modern.csd: A Trio from One Voice
// Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gMajor@global:i = ftgen(3, 0, 8, -2, 0, 2, 4, 5, 7, 9, 11, 12)
gMinor@global:i = ftgen(4, 0, 8, -2, 0, 2, 3, 5, 7, 8, 10, 12)
opcode PitchShifter(sig:a, kpitch:k, kfor:k, iff:i):a
  fsig:f = pvsanal(sig, iff, iff / 8, iff, 1)
  fsig2:f = pvscale(fsig, kpitch, kfor)
  aout:a = pvsynth(fsig2)
  xout aout
endop

opcode Autotune(sig:a, ksm:k, kfn:k, trans:k, bypass:k, fftsize:i):a

  imin:i = 220
  wtype:i = 1
  base:i = 440
  basemidi:i = 69

  fsig:f = pvsanal(sig, fftsize, fftsize / 8, fftsize, wtype)
  kfr:k, amp:k pvspitch fsig, 0.03
  // kfr, kamp pitchamdf asig, imin, imin*4

  if (kfr > 10) kgoto ok
  kfr = 440
ok:

  temp:k = 12 * (log(kfr / base) / log(2)) + basemidi

  midi:k = round(temp)

  pos:k init 0
test:
  note:k = tablekt:k(pos, kfn)  // get a pitch class
  ktest:k = midi % 12           // note mod 12
  note = (note + trans) % 12
  if ktest == note kgoto next   // test if note matches pitch class + transposition
  pos = pos + 1                 // increment table pos
  if pos >= 7 kgoto shift       // if more than our pitch class set we need to shift it
  kgoto test                    // loop back

shift:
  if (temp >= midi) kgoto plus
  midi = midi - 1
  kgoto next
plus:
  midi = midi + 1

next:
  pos = 0

  target:k = base * (2^((midi - basemidi) / 12))
  ratio:k = target / kfr
  ratioport:k = portk(ratio, ksm, base)

  fauto:f = pvscale(fsig, ratioport, 1) // transpose it

  if bypass == 0 then
  aout:a = pvsynth(fauto)
  else
  aout = sig
  endif
  xout aout
endop

instr 1
  kPitch:k init 0               // Pitch in semitones, -12 to 12
  Int1:k init 4                 // Second voice in semitones, -12 to 12
  Int2:k init 7                 // Third voice in semitones, -12 to 12
  Form:k init 1                 // Keep the formants, 0 to 2: no|yes|another way
  kScale:k init 0               // Scale, 0 to 1: major|minor
  Trans:k init 0                // Key, 0 to 11: C|C sharp|D|E flat|E|F|F sharp|G|A flat|A|B flat|B
  Smooth:k init 0.02            // Glide in seconds, 0.001 to 0.2
  k1:k init 0.8                 // Level of the first voice, 0 to 1
  k2:k init 0.6                 // Level of the second voice, 0 to 1
  k3:k init 0.6                 // Level of the third voice, 0 to 1
  Rvb:k init 0.3                // Reverb, 0 to 1
  ain:a = diskin2:a("sing.wav", 1, 0, 1) // the live input
  kp:k = semitone(kPitch)
  in1:a = PitchShifter(ain, kp, Form, 1024)
  in2:a = PitchShifter(ain, kp * semitone(Int1), Form, 1024)
  in3:a = PitchShifter(ain, kp * semitone(Int2), Form, 1024)
  out1:a = Autotune(in1, Smooth, kScale + 3, Trans, 0, 1024)
  out2:a = Autotune(in2, Smooth, kScale + 3, Trans, 0, 1024)
  out3:a = Autotune(in3, Smooth, kScale + 3, Trans, 0, 1024)
  mix:a = (out1 * k1 + out2 * k2 + out3 * k3) * 0.6
  aL:a, aR:a freeverb mix, mix, 0.7, 0.5
  outs (mix + aL * Rvb) * 2.6, (mix + aR * Rvb) * 2.6
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
