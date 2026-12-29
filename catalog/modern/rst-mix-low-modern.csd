<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-low-modern.csd: The Low End: a Push and a Hole
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The Low End: a Push and a Hole
// made for this library by Dr.B & Dr.C, December 2026
// More bass does not come from more of everything below 200 Hz. It comes from a push at one place,
// a hole a little above it, an even level, and a few overtones that tell the ear where the bass is.

opcode Level(a1:a, a2:a, att:k, rel:k):k  // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

opcode Split(ain:a, freq:k):(a, a)        // one sound becomes two bands. Added together, they are flat again
  low:a = butterlp(ain, freq)
  low = butterlp(low, freq)
  high:a = butterhp(ain, freq)
  high = butterhp(high, freq)
  xout low, high
endop

instr 1
  kpush:k init 5                          // Push, in decibels, 0 to 12
  freq:k init 58                          // Push at, 30 to 120
  hole:k init 4                           // The hole above it, in decibels, 0 to 12
  even:k init 0.4                         // How even, 0 to 1
  grit:k init 0.25                        // Overtones for small loudspeakers, 0 to 1
  mono:k init 1                           // The bass stands in the middle, 0 to 1
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  aL1:a, aLx:a Split aL, 180              // the low end, and the rest
  aR1:a, aRx:a Split aR, 180
  mid:a = (aL1 + aR1) * 0.5
  side:a = (aL1 - aR1) * 0.5 * (1 - mono)
  lev:k = Level(mid, mid, 15, 140)
  kgain:k = limit((-20 - lev) * even * 0.5, -12, 6) * limit((lev + 60) / 20, 0, 1)
  mid = mid * interp(ampdb(kgain))
  apush:a = eqfil(mid, freq, freq * 0.8, ampdb(kpush))
  bite:a = butterhp(tanh(apush * 4) - tanh(apush * 1.2), 120)
  apush = apush + butterlp:a(bite, 900) * grit * 0.5
  aLx = eqfil(aLx, 260, 200, ampdb(-hole)) // make room for the warmth, and not for the mud
  aRx = eqfil(aRx, 260, 200, ampdb(-hole))
  outs tanh(apush + side + aLx), tanh(apush - side + aRx)
endin

instr 2                                   // the same music without the effect, to compare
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
