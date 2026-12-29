<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-aside-modern.csd: A Reverb that Steps Aside
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// A Reverb that Steps Aside
// made for this library by Dr.B & Dr.C, December 2026
// While somebody sings, the room is quiet. In every pause it blooms.
// The reverb and the echo listen to the dry sound, and bow to it.

opcode Level(a1:a, a2:a, att:k, rel:k):k  // how loud is it, in decibels? attack and release in milliseconds
  kpeak:k = max_k(max(abs(a1), abs(a2)), 1, 1)
  env:k init 0
  time:k = (kpeak > env ? att : rel)
  env = kpeak + (env - kpeak) * exp(-ksmps * 1000 / (sr * max(time, 0.1)))
  xout dbamp(env + 0.000001)
endop

instr 1
  depth:k init 15                         // How far the room steps back, in decibels, 0 to 40
  kline:k init -30                        // It listens above, -60 to -6
  rel:k init 350                          // Times: Back again after, 30 to 2000
  att:k init 12                           // Times: Away within, 1 to 200
  size:k init 0.88                        // Room: How long, .5 to .97
  bri:k init 7000                         // Room: How bright, 800 to 16000
  wet:k init 0.6                          // Room: How much, 0 to 1.5
  kecho:k init 0.4                        // Echo: How much, 0 to 1
  time:k init 0.433                       // Echo: Time in seconds, .05 to .9
  dry:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  lev:k = Level(dry, dry, att, rel)
  duck:k = limit((lev - kline) / 12, 0, 1) // 0: a pause. 1: somebody sings
  back:a init 0
  aecho:a = vdelay3(dry + back * 0.45, a(port(time, 0.1, i(time)) * 1000), 1000)
  back = tone:a(aecho, 4000)
  aL:a, aR:a reverbsc dry + aecho * kecho, dry + aecho * kecho * 0.7, size, bri
  again:a = interp(ampdb(-depth * duck))
  outs (dry * 0.8 + (aL * wet + aecho * kecho) * again) * 0.69, (dry * 0.8 + (aR * wet + aecho * kecho * 0.6) * again) * 0.69
endin

instr 2                                   // the same room, and it does not listen
  dry:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  back:a init 0
  echo:a = delay(dry + back * 0.45, 0.433)
  back = tone(echo, 4000)
  aL:a, aR:a reverbsc dry + echo * 0.4, dry + echo * 0.28, 0.88, 7000
  outs (dry * 0.8 + aL * 0.6 + echo * 0.4) * 0.69, (dry * 0.8 + aR * 0.6 + echo * 0.24) * 0.69
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
