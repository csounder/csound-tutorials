<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 410-modern.csd: A Stream of Notes: MOSCIL
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 410
  num:i = p4                    // the key from the score, or...
  vel:i = p5
  midinoteonkey num, vel        // ...from a MIDI keyboard
  freq:k init p6                // controller 1: how fast the melody turns
  midicontrolchange 1, freq, 0.02, 3
  dur:k = linseg:k(p7, p3, p8)  // controller 2: duration, and pause, of each note
  midicontrolchange 2, dur, 0.5, 0.02
  kpitch:k init p9              // controller 3: the range of the melody
  midicontrolchange 3, kpitch, 0, 24
  k1:k = oscil:k(kpitch, freq, 1)
  // WITH AN EXTERNAL SYNTHESIZER: moscil 1, inum+k1, ivel, kdur, kdur
  trig:k = metro(0.5 / dur)
  if trig == 1 then
  event "i", 500, 0, dur, int(num + k1), vel
  endif
endin

instr 500                       // this instrument stands in for the external synthesizer
  env:k = linenr:k(p5 / 128 * 0.2, 0.005, 0.1, 0.01)
  a1:a = vco2(env, cpsmidinn(p4), 12)
  a1 = butterlp(a1, cpsmidinn(p4) * 5)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  vel  turn  dur1  dur2  range
i 410  0     8    60   100  .5    .1    .1    12
i 410  8     8    55   100  .13   .2    .03   24
</CsScore>
</CsoundSynthesizer>
