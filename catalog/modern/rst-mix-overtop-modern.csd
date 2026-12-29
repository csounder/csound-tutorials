<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-overtop-modern.csd: Over the Top
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Over the Top
// made for this library by Dr.B & Dr.C, December 2026
// Three bands, and each one is squeezed from both sides: what is loud comes down, and what is soft comes up.
// This is the sound of a great deal of electronic music. A little of it opens a mix, and all of it eats the mix.

opcode Level(a1:a, a2:a, att:k, rel:k):k        // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

opcode Split(ain:a, freq:k):(a, a)              // one sound becomes two bands. Added together, they are flat again
  low:a = butterlp(ain, freq)
  low = butterlp(low, freq)
  high:a = butterhp(ain, freq)
  high = butterhp(high, freq)
  xout low, high
endop

opcode Squeeze(lev:k, khi:k, klo:k, ratio:k):k  // the gain in decibels: down above one line, up below another
  kgain:k = 0
  if lev > khi then
  kgain = (khi - lev) * (1 - 1 / ratio)
  elseif lev < klo then
  kgain = min((klo - lev) * (1 - 1 / ratio), 30)
  kgain = kgain * limit((lev + 84) / 24, 0, 1)  // silence stays silent
  endif
  xout kgain
endop

instr 1
  depth:k init 0.5                              // Depth, 0 to 1
  time:k init 1                                 // Time: small is quick, .1 to 5
  ratio:k init 4                                // Ratio, 1.5 to 20
  khi:k init -24                                // Lines: Down above, -48 to -6
  klo:k init -36                                // Lines: Up below, -60 to -20
  low:k init 0                                  // Bands: Low, -18 to 18
  mid:k init 0                                  // Bands: Middle, -18 to 18
  high:k init 0                                 // Bands: High, -18 to 18
  kf1:k init 120                                // Crossing: Low to middle, 50 to 400
  kf2:k init 2500                               // Crossing: Middle to high, 800 to 8000
  kout:k init 0                                 // Output, -18 to 12
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  aL1:a, aLx:a Split aL, kf1                    // low, and the rest
  aR1:a, aRx:a Split aR, kf1
  aL2:a, aL3:a Split aLx, kf2                   // middle and high
  aR2:a, aR3:a Split aRx, kf2
  L1a:a, L1b:a Split aL1, kf2                   // the low band makes the same detour, and stays in phase
  R1a:a, R1b:a Split aR1, kf2
  aL1 = L1a + L1b
  aR1 = R1a + R1b
  k1:k = Level(aL1, aR1, 10 * time, 160 * time)
  k2:k = Level(aL2, aR2, 5 * time, 120 * time)
  k3:k = Level(aL3, aR3, 2 * time, 80 * time)
  kg1:k = Squeeze(k1, khi, klo, ratio)
  kg2:k = Squeeze(k2, khi, klo, ratio)
  kg3:k = Squeeze(k3, khi, klo, ratio)
  ag1:a = interp(ampdb((kg1 + 10) * depth + low)) // <- the depth turns the gain, not a mix of dry and wet
  ag2:a = interp(ampdb((kg2 + 10) * depth + mid))
  ag3:a = interp(ampdb((kg3 + 10) * depth + high))
  all:k = ampdb(kout)
  aoL:a = (aL1 * ag1 + aL2 * ag2 + aL3 * ag3) * all
  aoR:a = (aR1 * ag1 + aR2 * ag2 + aR3 * ag3) * all
  outs tanh(aoL), tanh(aoR)
endin

instr 2                                         // the same music without the effect, to compare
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
