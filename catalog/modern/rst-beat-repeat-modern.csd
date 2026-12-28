<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-beat-repeat-modern.csd: rst-beat-repeat
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Beat Repeat
// made for this library by Dr.B & Dr.C, December 2026
// Now and then it holds on to a small piece of the loop, and plays it again and again.

seed 0
gDrum@global:i = ftgen(1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1) // two seconds, one bar

instr 1
  cps:i = p4             // Pitch: 261.63 is the pitch of the recording
  amp:i = p5             // Loudness
  chance:k init 0.7      // Chance, 0 to 1
  grid:k init 16         // Grid: parts of a bar, 4 to 64
  vari:k init 1          // How much the grid may change, 0 to 3
  gate:k init 0.25       // How long it lasts, in bars, .06 to 1
  fall:k init -0.8       // Each repeat goes up or down in semitones, -4 to 4
  decay:k init 0.9       // Each repeat is this much softer, .5 to 1
  rate:i = cps / 261.6256
  len:i = ftlen(gDrum)
  pos:k init 0           // the place in the bar, from 0 to 1. It never stops
  old:k init -1
  hold:k init 0
  kstart:k init 0
  size:k init 0.0625
  gone:k init 0
  pos = (pos + rate * ksmps / len) % 1
  kq:k = int(pos * 4)    // at every quarter it throws the dice
  if kq != old then
  old = kq
  if hold == 0 && random:k(0, 1) < chance then
  hold = 1
  gone = 0
  kstart = kq / 4
  size = 1 / (grid * pow(2, int(random:k(0, vari + 0.999))))
  endif
  endif
  read:k = pos
  kn:k = 0
  if hold == 1 then
  kn = int(gone / size)  // the repeat that we are in
  read = kstart + (gone - kn * size) * semitone(kn * fall)
  gone = gone + rate * ksmps / len
  if gone >= gate then
  hold = 0
  endif
  endif
  jump:k = (abs(read - delayk(read, ksmps / sr)) > 0.002 ? 0 : 1)
  sig:a = table3:a(interp(read * len), gDrum, 0, 0, 1)
  sig *= interp(jump)    // no click where it jumps
  sig *= pow(decay, kn) * linsegr:a(0, 0.003, 1, 0.05, 0) * amp
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 8 261.63 .8
i 1 8 8 220    .8
e
</CsScore>
</CsoundSynthesizer>
