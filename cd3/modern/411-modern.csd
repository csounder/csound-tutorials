<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 411-modern.csd: A Diatonic Melody: KON
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Melody@global:i  = ftgen(1, 0, 512, 10, 1, 1, 1, 1)  // melody shape
Octaves@global:i = ftgen(2, 0, 128, -17, 0, -24, 7, -12, 14, 0, 21, 12, 28, 24, 35, 36, 42, 48, 49, 60, 56, 72, 63, 84, 70, 96, 77, 108)  // octaves
Major@global:i   = ftgen(3, 0, 16, -2, 0, 2, 4, 5, 7, 9, 11)  // C major scale
Rhythm@global:i  = ftgen(4, 0, 16, -2, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0)  // rhythm shape

instr 411
  inum:i = p4              // the key from the score, or...
  vel:i = p5
  midinoteonkey inum, vel  // ...from a MIDI keyboard
  freq:k init p6           // controller 1: how fast the melody turns
  midicontrolchange 1, freq, 0.02, 3
  kpitch:k init p7         // controller 2: the range, in steps of the scale
  midicontrolchange 2, kpitch, 0, 14
  ktempo:k init p8         // controller 3: the speed of the rhythm
  midicontrolchange 3, ktempo, 0.2, 25
  knum:k = oscil:k(kpitch, freq, 1)
  knum = knum - 11         // offset for C4 correspondence
  oct:k = limit:k(knum + inum, 0, 96)
  oct = table:k(oct, 2)    // the octave
  note:k = wrap:k(knum + inum, 0, 7)
  note = table:k(note, 3)  // the step of the scale
  rythm:k = oscil:k(1, ktempo, 4)
  knum = samphold:k(oct + note, rythm)
  // WITH AN EXTERNAL SYNTHESIZER: midion 1, knum, ivel
  if changed:k(knum) == 1 && knum > 0 then
  event "i", 500, 0, 0.15, knum, vel
  endif
endin

instr 500                  // this instrument stands in for the external synthesizer
  env:k = linenr:k(p5 / 128 * 0.2, 0.005, 0.1, 0.01)
  a1:a = vco2(env, cpsmidinn(p4), 12)
  a1 = butterlp(a1, cpsmidinn(p4) * 5)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  key  vel  turn  range  tempo
i 411  0     10   60   100  .15   7      2
i 411  10    8    62   100  .37   10     3
</CsScore>
</CsoundSynthesizer>
