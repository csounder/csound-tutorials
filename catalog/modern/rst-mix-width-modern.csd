<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-width-modern.csd: Width, with the Bass in the Middle
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Width, with the Bass in the Middle
// made for this library by Dr.B & Dr.C, December 2026
// The middle is what both sides have in common. The side is the difference between them.
// Each band gets its own width, and what is made new here disappears in mono without a trace.

opcode Split(ain:a, freq:k):(a, a) // one sound becomes two bands. Added together, they are flat again
  low:a = butterlp(ain, freq)
  low = butterlp(low, freq)
  high:a = butterhp(ain, freq)
  high = butterhp(high, freq)
  xout low, high
endop

instr 1
  high:k init 1.7              // Width: High, 0 to 3
  kmid:k init 1.3              // Width: Middle, 0 to 3
  low:k init 0                 // Width: Low, 0 to 1
  knew:k init 0.35             // New width for a narrow sound, 0 to 1
  kf1:k init 160               // Crossing: Low to middle, 60 to 400
  kf2:k init 2800              // Crossing: Middle to high, 1000 to 8000
  mono:k init 0                // Listen in mono, 0 to 1
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  amid:a = (aL + aR) * 0.5     // what they share
  side:a = (aL - aR) * 0.5     // how they differ
  ae1:a = delay(amid, 0.0113)  // a new side: echoes too short to be echoes
  ae2:a = delay(amid, 0.0197)
  anew:a = butterhp(ae1 - ae2, 300)
  side = side + anew * knew * 0.5
  as1:a, asx:a Split side, kf1
  as2:a, as3:a Split asx, kf2
  side = as1 * low + as2 * kmid + as3 * high
  side = side * (1 - mono)     // in mono, the side is gone, and the middle is as it was
  outs (amid + side) * 0.85, (amid - side) * 0.85
endin

instr 2                        // the same music without the effect, to compare
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
