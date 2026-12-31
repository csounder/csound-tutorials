<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-pw-modern.csd: Pulse Width by Reading Faster
// Paul M. Winkler. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, -7, 30000, 256, 30000, 0, -30000, 256, -30000)  // square wave, !normalized

// ;;copyright 1998 Paul M. Winkler,
// ++++
// Last modified: Wed Dec 9 20:32:30 1998

instr 1
  // simulated pulse width modulation

  // this works! but p5 should be handled better.
  ipitch:i = cpspch(p4)
  index:a = phasor:a(ipitch)

  // make the width (p5) 'feel' a little nicer -- an exponential curve from
  // FTLEN/2 to ftlen, controlled by a linear percentage (0 to 100).
  // this is not great: p5 less than about 10 is too small!

  length:i = ftlen(1)
  num:i = p5 * p5 * 0.0001    // normalize it to 0 - 1

  // pow would be a better solution, but it's broken in my csound version?

  range:i = (length + (num * length)) * 0.5
  index = index * range
  // display   aindex, .1
  aout:a = table:a(index, 1)  // use f1
  outall (aout / 32768)*0.15
endin

instr 2
  // Same thing, only pulse width is controlled by an envelope.
  ipitch:i = cpspch(p4)
  index:a = phasor:a(ipitch)
  length:i = ftlen(1)
  range:k = expseg:k(length * 0.5, p3 * 0.5, length, p3 * 0.5, length * 0.5)
  index = index * range
  aout:a = table:a(index, 1)  // table 1
  outall (aout / 32768)*0.15
endin
</CsInstruments>
<CsScore>
// COPYRIGHT 1998 PAUL M. WINKLER,
//  last modified: wed dec  9 20:34:05 1998

//   AT DUR PCH    WIDTH

t 0 180
i 1 0 1  6.00 100
i . + .5 6.02 100
i . . .  .    50
i . . .  6.03 50
i . . .  6.00 10
i . . .  6.01 10
i . . .  6.10 10
i . . .  7.10 20
i . . .  7.08 .
i . . .  7.07 40
i . . .  6.07 .
i . . .  5.07 60
i . . .  4.07 .
i . . .  5.07 80
i . . .  4.07 .
i . . .  5.07 100
i . . .  4.07 >
i . . 2  5.07 30

s
t 0 120
i 2 1 3 5.00
i 2 + 3 5.11
i 2 . 3 6.10
i 2 . 3 7.09
i 2 . 3 8.08
i 2 . 3 9.07
i 2 . 3 10.06
i 2 . 3 11.05  // QUITE BAD ALIASING THERE!
</CsScore>
</CsoundSynthesizer>
