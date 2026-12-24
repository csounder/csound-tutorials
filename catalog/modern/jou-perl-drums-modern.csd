<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-perl-drums-modern.csd: Drums from Perl
// Jacob Joaquin. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, -7, -1, 4096, 1, 4096, -1)
Tab3@global:i = ftgen(3, 0, 8192, -7, -1, 8192, 1)
Tab5@global:i = ftgen(5, 0, 8192, -7, 1, 200, 1, 0, -1, 7912, -1)

instr 1
  dur:i = p3
  amp:i = p4

  env1:k = expseg:k(900, 0.01, 50, dur - 0.01, 20)
  sig1:a = oscil3:a(1, env1, 1)
  env2:k = line:k(1, dur, 0)
  sig1 = sig1 * env2

  sig2:a = gauss:a(1)
  env5:k = expseg:k(800, 0.1, 50, dur - 0.1, 20)
  sig2 = tone(sig2, env5)

  mix:a = sig1 + sig2

  env5 = expseg:k(500, 0.05, 60, dur - 0.05, 20)
  mix = rezzy(mix, env5, 10)

  env6:k = linseg:k(50, dur, 20)
  osc:a = oscil3:a(1, env6, 1)

  env4:k = expseg:k(2, 0.15, 1, dur - 0.15, 1)
  env4 = env4 - 1

  mix = (mix * 0.8 + osc * 1.2) * 0.458 * env4 * amp

  outall mix
endin

instr 2
  dur:i = p3
  dynamic:i = p4

  tri:a = oscil3:a(1, 111 + dynamic * 5, 2)
  areal:a, aimag:a hilbert tri

  fshift:i = 175
  asin:a = oscil3:a(1, fshift, 1)
  acos:a = oscil3:a(1, fshift, 1, 0.25)
  mod1:a = areal * acos
  mod2:a = aimag * asin
  shift1:a = (mod1 + mod2) * 0.7

  fshift2:i = 224
  asin = oscil3:a(1, fshift2, 1)
  acos = oscil3:a(1, fshift2, 1, 0.25)
  mod1 = areal * acos
  mod2 = aimag * asin
  shift2:a = (mod1 + mod2) * 0.7

  env1:k = linseg:k(1, 0.15, 0, dur - 0.15, 0)
  shiftmix:a = (shift1 + shift2) * env1

  osc1:a = oscil3:a(1, 180, 1)
  osc2:a = oscil3:a(1, 330, 1)
  env2:k = linseg:k(1, 0.08, 0, dur - 0.08, 0)
  oscmix:a = (osc1 + osc2) * env2

  anoise:a = gauss:a(1)
  anoise = butterhp(anoise, 2000)
  anoise = butterlp(anoise, 3000 + dynamic * 3000)
  anoise = butterbr(anoise, 4000, 200)
  env3:k = expseg:k(2, 0.15, 1, dur - 0.15, 1)
  anoise = anoise * (env3 - 1)

  mix:a = oscmix + shiftmix + anoise * 4

  outall mix * 0.214 * dynamic
endin

instr 3
  dur:i = p3
  dynamic:i = p4

  freq:i = 125 + (2 * dynamic)
  a1:a = oscil:a(1, freq * 1, 5)
  a2:a = oscil:a(1, freq * 2.333, 5)
  a3:a = oscil:a(1, freq * 3.578, 5)
  a4:a = oscil:a(1, freq * 5.123, 5)
  a5:a = oscil:a(1, freq * 7.632, 5)
  a6:a = oscil:a(1, freq * 9.843, 5)
  mix:a = a1 + a2 + a3 + a4 + a5 + a6

  decay1:i = 0.08 + (0.03 * (1 - dynamic))
  env1:k = expseg:k(1, 0.01, 2, decay1, 1, dur - decay1 - 0.01, 1)
  env1 = env1 - 1
  mix = mix * env1

  decay2:i = 0.11 + 0.05 * dynamic
  env2:k = linseg:k(1, decay2, 0, dur - decay2, 0)
  anoise:a = gauss:a(1)

  mix = (anoise * env2) + mix * 0.5
  mix = butterhp(mix, 7000)
  mix = butterlp(mix, 9000 + dynamic * 3000)

  outall mix * 0.305 * dynamic
endin
</CsInstruments>
<CsScore>
t 0 100

i 3 0.0000  1 1.0000
i 3 0.5000  1 1.0000
i 3 1.0000  1 1.0000
i 3 1.5000  1 1.0000
i 3 2.0000  1 1.0000
i 3 2.5000  1 1.0000
i 3 3.0000  1 1.0000
i 3 3.5000  1 1.0000
i 2 1.0000  1 1.0000
i 2 3.0000  1 1.0000
i 1 0.0000  1 1.0000
i 1 2.0000  1 1.0000
i 1 2.5000  1 1.0000
i 3 4.0000  1 0.8000
i 3 4.5000  1 0.4000
i 3 5.0000  1 0.6667
i 3 5.5000  1 0.4000
i 3 6.0000  1 0.8000
i 3 6.5000  1 0.4000
i 3 7.0000  1 0.6667
i 3 7.5000  1 0.4000
i 2 5.0000  1 0.5333
i 2 7.0000  1 0.5333
i 2 7.7500  1 0.6667
i 1 4.0000  1 0.5333
i 1 6.0000  1 0.8000
i 1 6.5000  1 0.6667
i 3 8.0000  1 0.8000
i 3 8.5000  1 0.4000
i 3 9.0000  1 0.6667
i 3 9.5000  1 0.4000
i 3 10.0000 1 0.8000
i 3 10.5000 1 0.4000
i 3 11.0000 1 0.6667
i 3 11.5000 1 0.4000
i 2 9.0000  1 0.5333
i 2 11.0000 1 0.5333
i 2 11.7500 1 0.6667
i 1 8.0000  1 0.5333
i 1 10.0000 1 0.6667
i 1 10.5000 1 0.5333
i 3 12.0000 1 1.0000
i 3 12.3333 1 0.5333
i 3 12.6667 1 0.5333
i 3 13.0000 1 0.6667
i 3 13.3333 1 0.5333
i 3 13.6667 1 0.5333
i 3 14.0000 1 1.0000
i 3 14.3333 1 0.5333
i 3 14.6667 1 0.5333
i 3 15.0000 1 0.6667
i 3 15.3333 1 0.5333
i 3 15.6667 1 0.5333
i 2 13.0000 1 0.8000
i 2 15.0000 1 0.8000
i 1 12.0000 1 1.0000
i 1 14.0000 1 1.0000
i 3 16.0000 1 1.0000
i 3 16.3333 1 0.5333
i 3 16.6667 1 0.5333
i 3 17.0000 1 0.6667
i 3 17.3333 1 0.5333
i 3 17.6667 1 0.5333
i 3 18.0000 1 1.0000
i 3 18.3333 1 0.5333
i 3 18.6667 1 0.5333
i 3 19.0000 1 0.6667
i 3 19.3333 1 0.5333
i 3 19.6667 1 0.5333
i 2 17.0000 1 0.8000
i 2 19.0000 1 0.8000
i 1 16.0000 1 1.0000
i 1 18.0000 1 1.0000
i 3 20.0000 1 0.6667
i 3 20.2500 1 0.6667
i 3 20.5000 1 0.6667
i 3 20.7500 1 0.6667
i 3 21.0000 1 0.6667
i 3 21.2000 1 0.6667
i 3 21.4000 1 0.6667
i 3 21.6000 1 0.6667
i 3 21.8000 1 0.6667
i 3 22.0000 1 0.6667
i 3 22.1667 1 0.6667
i 3 22.3333 1 0.6667
i 3 22.5000 1 0.6667
i 3 22.6667 1 0.6667
i 3 22.8333 1 0.6667
i 3 23.0000 1 0.6667
i 3 23.1429 1 0.6667
i 3 23.2857 1 0.6667
i 3 23.4286 1 0.6667
i 3 23.5714 1 0.6667
i 3 23.7143 1 0.6667
i 3 23.8571 1 0.6667
i 2 21.0000 1 1.0000
i 2 23.0000 1 1.0000
i 1 20.0000 1 1.0000
i 1 22.0000 1 1.0000
i 1 22.7500 1 1.0000
i 3 24.0000 1 0.6667
i 3 25.0000 1 0.6667
i 3 26.0000 1 0.6667
i 3 27.0000 1 0.6667
i 2 25.0000 1 0.8000
i 2 26.5000 1 0.8000
i 1 24.0000 1 1.0000
i 1 24.5000 1 1.0000
i 1 25.5000 1 1.0000
i 1 26.0000 1 1.0000
e
</CsScore>
</CsoundSynthesizer>
