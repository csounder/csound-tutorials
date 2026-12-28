<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-warp-beats-modern.csd: Warp Beats
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Warp Beats: a new tempo for a drum loop, without a new pitch
// made for this library by Dr.B & Dr.C, December 2026
// The way a sampler does it: cut the loop at the sixteenths, and give each slice a new place.
// When the tempo is slower there is a gap, and the end of the slice fills it, forward and back.

seed 0
gDrum@global:i = ftgen(1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1) // two seconds, one bar

instr 1
  cps:i = p4                             // Pitch: 261.63 is the pitch of the recording
  amp:i = p5                             // Loudness
  ktempo:k init 0.7                      // Tempo, .25 to 2
  grid:k init 16                         // Slices in a bar, 4 to 32
  fill:k init 2                          // The gap, 0 to 2: silence | loop | forward and back
  shuf:k init 0                          // Shuffle the slices, 0 to 1
  back:k init 0                          // Some slices backwards, 0 to 1
  rate:i = cps / 261.6256
  len:i = ftlen(gDrum)
  beat:k init 0
  old:k init -1
  env:k = linsegr:k(0, 0.003, 1, 0.05, 0)
  beat = (beat + ktempo * ksmps / len) % 1
  now:k = int(beat * int(grid))
  if now != old then
  old = now
  dice1:k = random:k(0, 1)
  dice2:k = random:k(0, int(grid))
  dice3:k = random:k(0, 1)
  which:k = (dice1 < shuf ? int(dice2) : now)
  back2:k = (dice3 < back ? 1 : 0)
  slice:k = len / int(grid)
  event "i", 2, 0, len / sr / int(grid) / ktempo + 0.004, which * slice, slice, rate, amp * env, int(fill), back2
  endif
endin

instr 2                                  // one slice
  from:i = p4
  size:i = p5
  rate:i = p6
  fill:i = p8
  idx:a = line:a(0, p3, p3 * rate * sr)  // how many samples have gone by
  half:i = size * 0.5
  aover:a = idx - size                   // past the end of the slice?
  loop:a = aover % half
  aturn:a = (aover / half) % 2           // which way: back first, and then forward
  kover:k = downsamp(aover)
  kturn:k = downsamp(aturn)
  if kover < 0 then
  read:a = idx
  mul:a = a(1)
  elseif fill == 0 then
  read = size
  mul = 0
  elseif fill == 1 then
  read = half + loop
  mul = 0.8
  else
  read = (kturn < 1 ? size - loop : half + loop)
  mul = 0.8
  endif
  read = (p9 == 1 ? size - read : read)
  sig:a = table3:a(from + read, gDrum)
  fade:k = linseg:k(0, 0.001, 1, p3 - 0.005, 1, 0.004, 0)
  sig *= mul * tonek:k(fade, 2000) * p7
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0   8   261.63 .8
i 1 8.2 5.7 196    .8
i 1 14  5.7 392    .7
e
</CsScore>
</CsoundSynthesizer>
