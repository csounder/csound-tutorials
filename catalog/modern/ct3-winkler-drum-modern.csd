<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-winkler-drum-modern.csd: A Click through a Moog Filter
// Paul M. Winkler. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 2, 1, 0)  // IMPULSE... WORKS BUT SOUNDS BAD
Tab2@global:i = ftgen(2, 0, 32769, 10, 1)  // SINE WAVE

// ;;copyright 1998 paul m. winkler,
// last modified: wed jul 21 07:05:31 1999

// attempts at simulating analog drum synths.

instr 1                                  // dumb drum 1 (kick/tom)
  // self-resonating lowpass filter
  dur:i = p3
  icutoff:i = p4
  res:i = 3                              // self-resonates at 1
  iscale:i = 3.05 / (res)                // not accurate, but ballpark.
  // note that larger resonances make sound louder, richer, and fatter.
  // suggested range: 1 to 3 for deep stuff, up to 200 for very synthy.
  // try as low as .7 for short-decay, non-oscillating thuds, but then amplitude must
  // be seriously boosted.
  sig:a = osciln(1, 1 / dur, 1, 1)
  // should use a better pulse signal, it's too "ticky".
  kcutoff:k = linseg:k(icutoff, dur, 0)  // env. for filter
  aout:a = moogvcf(sig, kcutoff, res)
  outall aout * iscale
endin

instr 2                                  // DUMB DRUM 2 (kick/bass)

  // sine oscillator
  dur:i = p3
  ipitch:i = p4
  amp:i = p5
  env:k = linseg:k(amp, dur, 0.01)       // change to linseg to get
  // a total drum-n-bass bass sound.  with expseg, decay of at least
  // 0.5 is nice; with linseg, as low as .1
  sig:a = oscili:a(env, ipitch, 2)
  outall sig

endin
</CsInstruments>
<CsScore>
// SCO
// COPYRIGHT 1998 PAUL M. WINKLER,
// LAST MODIFIED: TUE AUG 24 14:39:34 1999

t 0 80
i 1 0 .25 100
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   >
i 1 + .   50

s
t 0 100
i 2 2  .1 100 .916
i 2 3  .  >   .
i 2 4  .  >   .
i 2 5  .  >   .
i 2 6  .  >   .
i 2 7  .  >   .
i 2 8  .  >   .
i 2 9  .  >   .
i 2 10 .  >   .
i 2 11 .  >   .
i 2 12 .  30  .
</CsScore>
</CsoundSynthesizer>
