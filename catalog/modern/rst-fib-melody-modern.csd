<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-melody-modern.csd: Fibonacci Melody
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Melody
// made for this library by Dr.B & Dr.C, December 2026
// Add the last two notes, and if the sum is larger than your scale, begin again below. 1, 1, 2, 3, 5, 8, 13 ... modulo 7
// comes back after 16 notes, modulo 8 after 12, modulo 10 after 60. A second voice reads the same row three times slower.

gScale@global:i = ftgen(0, 0, 8, -2, 0, 2, 3, 5, 7, 9, 10)

opcode Tone(deg:k, kup:k):k  // a step of the scale, in half steps above the root
  kst:k = table:k(deg % 7, gScale)
  kout:k = kst + 12 * (int(deg / 7) + kup)
  xout kout
endop

instr 1
  cps:i = p4                 // Pitch
  amp:i = p5                 // Loudness
  ktempo:k init 6            // Notes in a second, 1 to 16
  mod:k init 7               // The number to divide by, 3 to 13
  bri:k init 3               // Brightness, 0 to 8
  leg:k init 1.6             // Length of the notes, .3 to 6
  ka:k init 0
  kb:k init 1
  kc:k init 0
  kd:k init 1
  kn:k init 0
  tick:k = metro(ktempo)
  if tick == 1 then
  kst:k = Tone(kb, 1)
  acc:k = (kb == 0 ? 1 : 0.7) // the zero is the root, and it gets the accent
  event "i", 11, 0, leg / ktempo, amp * acc, cps * semitone(kst), bri, 0.35
  kt:k = (ka + kb) % int(mod)
  ka = kb
  kb = kt
  if kn % 3 == 0 then        // the slow voice, below
  kst = Tone(kd, 0)
  event "i", 11, 0, leg * 3 / ktempo, amp * 0.8, cps * semitone(kst), bri * 0.5, 0.7
  kt = (kc + kd) % int(mod)
  kc = kd
  kd = kt
  endif
  kn = kn + 1
  endif
endin

instr 11
  aenv:a = linsegr:a(0, 0.004, 1, p3, 0.15, 0.2, 0)
  kenv:k = expseg:k(1, 0.5, 0.1, 5, 0.05)
  mod:a = poscil:a(p6 * kenv * p5, p5 * 2)
  sig:a = poscil:a(p4 * 0.35, p5 + mod)
  aL:a, aR:a pan2 sig * aenv, p7
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0  6 146.83 .8
i 1 6  6 130.81 .8
i 1 12 5 146.83 .8
e
</CsScore>
</CsoundSynthesizer>
