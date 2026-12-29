<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-ceiling-modern.csd: The Last One: Loudness and a Ceiling
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// The Last One: Loudness and a Ceiling
// made for this library by Dr.B & Dr.C, December 2026
// Two things happen at the end of every mastering. The music is brought to a loudness,
// and nothing may go beyond the ceiling. The limiter sees every peak before it arrives.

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
  goal:k init -14                              // Loudness, in LUFS, -24 to -6
  kceil:k init -1                              // Ceiling, in decibels, -6 to 0
  slow:k init 3                                // How slowly it finds the loudness, .5 to 20
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  louds:k = Loudness(aL, aR, slow)
  kgain:k = (louds > -50 ? limit(goal - louds, -12, 24) : 0)
  kgain = port(kgain, 0.5)
  aoL:a, aoR:a Ceiling aL * interp(ampdb(kgain)), aR * interp(ampdb(kgain)), ampdb(kceil)
  outs aoL, aoR
endin

instr 2                                        // the same music without the effect, to compare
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
