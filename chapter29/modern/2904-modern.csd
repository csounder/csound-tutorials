<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2904-modern.csd: Guitar Sub-Octave Generator
// Michael A. Pocino. From The Csound Book, chapter 29. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Square@global:i  = ftgen(1, 0, 2, 2, -1, 1)  // square wave
Greater@global:i = ftgen(2, 0, 32, 7, 0, 16, 0, 0, 1, 16, 1)  // comparator, 0 or 1

opcode above(x:a, ref:k):(a)                  // 1 when x is above ref, 0 when it is below
  xout(table:a((x - ref) * 6.5 + 16, Greater))
endop

opcode schmitt(x:a, level:i):(a)              // adaptive Schmitt trigger
  limit:k = rms(x) * level
  high:a = above(x, limit)
  low:a = above(-x, limit)
  xout(samphold(high - low, high + low))
endop

opcode divideByTwo(pulse:a):(a)               // changes its sign once in every cycle of the pulse
  edge:a = delay1(pulse) - pulse
  xout(table:a(phasor:a(abs(edge * sr / 8)), Square, 1))
endop

instr 2904                                    // sub-octave generator
  guitar:a = soundin("guitar.aif")
  trigger:a = schmitt(butterlp(guitar, 700), 0.4)
  sub:a = tone(divideByTwo(trigger), 3000) * guitar
  outall(p5 * butterlp(sub, 600) + p4 * guitar)
endin
</CsInstruments>
<CsScore>
// THE GUITAR
//ins   strt  dur  direct  sub
i 2904  0     4    .8      0

// THE SUB-OCTAVE
//ins   strt  dur  direct  sub
i 2904  4.2   4    0       1

// BOTH
//ins   strt  dur  direct  sub
i 2904  8.4   4    .7      .5
</CsScore>
</CsoundSynthesizer>
