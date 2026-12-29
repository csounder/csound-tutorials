<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-chain-modern.csd: The Whole Chain
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The Whole Chain
// made for this library by Dr.B & Dr.C, December 2026
// Five workers in a row: tone, glue, air, width, and a ceiling. Each one has one or two knobs.
// The last switch brings back the rough mix, at exactly the same loudness, so that nobody is fooled.

opcode Level(a1:a, a2:a, att:k, rel:k):k       // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

opcode Split(ain:a, freq:k):(a, a)             // one sound becomes two bands. Added together, they are flat again
  low:a = butterlp(ain, freq)
  low = butterlp(low, freq)
  high:a = butterhp(ain, freq)
  high = butterhp(high, freq)
  xout low, high
endop

gAhead@global:i = 8                            // it looks 8 blocks ahead, that is 5.8 milliseconds

opcode Ceiling(aL:a, aR:a, kceil:k):(a, a)     // nothing gets through that is louder than kceil
  kneed:k[] init 32
  khold:k[] init 32
  kn:k init 0
  kpeak:k = max_k(max(abs(aL), abs(aR)), 1, 1)
  kneed[kn] = min(1, kceil / max(kpeak, 0.00001)) // the gain that this block needs
  kmin:k = 1
  kj:k = 0
  while kj < gAhead + 1 do                     // the smallest gain of everything that is on its way
  kmin = min(kmin, kneed[(kn - kj + 32) % 32])
  kj += 1
  od
  khold[kn] = kmin
  mean:k = 0
  kj = 0
  while kj < gAhead do                         // and the way there, as a soft slope
  mean += khold[(kn - kj + 32) % 32] / gAhead
  kj += 1
  od
  kn = (kn + 1) % 32
  back:k init 1
  back = min(mean, back + (1 - back) * 0.006)  // back again, slowly
  again:a = interp(back)
  adL:a = delay(aL, gAhead * ksmps / sr)
  adR:a = delay(aR, gAhead * ksmps / sr)
  xout adL * again, adR * again
endop

opcode Loudness(aL:a, aR:a, time:k):k          // as the ear hears it: less bass, a little more treble. In LUFS
  awL:a = rbjeq(butterhp:a(aL, 60), 1700, 1.585, 0.7, 1, 8)
  awR:a = rbjeq(butterhp:a(aR, 60), 1700, 1.585, 0.7, 1, 8)
  kpow:k = k(tone:a(awL * awL + awR * awR, 0.16 / 0.4))
  slow:k = portk(kpow, time)
  xout 10 * log10(max(slow, 0.0000001)) - 0.7
endop

instr 1
  all:k init 1                                 // Before or after, at the same loudness, 0 to 1
  low:k init -2                                // Tone: Low, -9 to 9
  mud:k init -3                                // Tone: At 300 Hz, -9 to 9
  ring:k init -8                               // Tone: At 2900 Hz, -15 to 9
  air:k init 5                                 // Tone: High, -9 to 12
  glue:k init 0.5                              // Glue, 0 to 1
  new:k init 0.35                              // Exciter, 0 to 1
  wide:k init 1.6                              // Width, 0 to 3
  goal:k init -14                              // Loudness, in LUFS, -24 to -6
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  a1:a = rbjeq(aL, 90, ampdb(low), 0.7, 1, 10) // 1. tone: two shelves and two bells
  a2:a = rbjeq(aR, 90, ampdb(low), 0.7, 1, 10)
  a1 = eqfil(a1, 300, 250, ampdb(mud))
  a2 = eqfil(a2, 300, 250, ampdb(mud))
  a1 = eqfil(a1, 2900, 400, ampdb(ring))
  a2 = eqfil(a2, 2900, 400, ampdb(ring))
  a1 = rbjeq(a1, 7000, ampdb(air), 0.7, 1, 8)
  a2 = rbjeq(a2, 7000, ampdb(air), 0.7, 1, 8)
  lev:k = Level(butterhp:a(a1, 130), butterhp:a(a2, 130), 20, 180) // 2. glue
  again:a = interp(ampdb(-max(0, lev + 26) * 0.66 * glue))
  a1 = a1 * again
  a2 = a2 * again
  ah1:a = butterhp(a1, 3500)                   // 3. new overtones
  ah2:a = butterhp(a2, 3500)
  a1 = a1 + butterhp:a(tanh(ah1 * 8 + 0.4), 5200) * new * 0.25
  a2 = a2 + butterhp:a(tanh(ah2 * 8 + 0.4), 5200) * new * 0.25
  mid:a = (a1 + a2) * 0.5                      // 4. the side without its bass, and wider
  side:a = butterhp((a1 - a2) * 0.5, 160)
  side = side * wide
  a1 = mid + side
  a2 = mid - side
  kl1:k = Loudness(a1, a2, 3)                  // 5. the loudness that you want ...
  kl0:k = Loudness(aL, aR, 3)
  kg1:k = port((kl1 > -50 ? limit(goal - kl1, -12, 24) : 0), 0.5)
  kg0:k = port((kl0 > -50 ? limit(goal - kl0, -12, 24) : 0), 0.5)
  ka:k = port(all, 0.02, 1)
  a1 = a1 * interp(ampdb(kg1) * ka) + aL * interp(ampdb(kg0) * (1 - ka))
  a2 = a2 * interp(ampdb(kg1) * ka) + aR * interp(ampdb(kg0) * (1 - ka))
  a1, a2 Ceiling a1, a2, ampdb(-1)             // ... and the ceiling
  outs a1, a2
endin

instr 2                                        // the rough mix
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
