<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-trapped-midi-9-modern.csd: Trapped for Keyboard: Shaking Chord
// Richard Boulanger. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 8192, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 8192, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1)

grvb@global:a init 0
gdel@global:a init 0

instr 1

  // p4 = delay send factor
  // p5 = freq
  // p6 = amp
  // p7 = reverb send factor
  // p8 = rand amp
  // p9 = rand freq

  cps:i = cpsmidinn(p4)

  ip3:i = 6.72441      // controller 26, 2 to 8
  kp4:k init 0.787402  // controller 22, 0 to 1
  freq:i = cps * 0.25
  ip6:i = 0.503937     // controller 21, 0 to 1
  kp7:k init 0.267717  // controller 23, 0 to 1
  kp8:k init 6.69291   // controller 24, 0 to 10
  kp9:k init 142.52    // controller 25, 100 to 400

  k2:k = randh:k(kp8, kp9, 0.1)
  k3:k = randh:k(kp8 * 0.98, kp9 * 0.91, 0.2)
  k4:k = randh:k(kp8 * 1.2, kp9 * 0.96, 0.3)
  k5:k = randh:k(kp8 * 0.9, kp9 * 1.3)

  env:k = linen:k((ip6 * p5 / 127), ip3 * 0.2, ip3, ip3 * 0.8)

  a1:a = oscil:a(env, freq + k2, 1, 0.2)
  a2:a = oscil:a(env * 0.91, (freq + 0.004) + k3, 2, 0.3)
  a3:a = oscil:a(env * 0.85, (freq + 0.006) + k4, 3, 0.5)
  a4:a = oscil:a(env * 0.95, (freq + 0.009) + k5, 4, 0.8)

  mix:a = a1 + a2 + a3 + a4

  gate:k = linseg:k(0, 0.001, 1, ip3 * 0.998, 1, 0.001, 0)
  mgate:k = linsegr:k(0, 0.1, 1, 2, 0)
  kg:k = gate * mgate
  outs ((a1 + a3) * kg) * 0.41, ((a2 + a4) * kg) * 0.41
  grvb = grvb + ((mix * kp7) * kg)
  gdel = gdel + ((mix * kp4) * kg)
endin

instr 98
  sig:a = delay(gdel, 0.08)
  outs sig * 0.41, sig * 0.41
  gdel = 0
endin

instr 99
  k1:k = oscil:k(0.5, p4, 1)
  k2:k = 0.5 + k1
  k3:k = 1 - k2
  sig:a = reverb(grvb, 2.1)
  outs (sig * k2) * 0.41, ((sig * k3) * (-1)) * 0.41
  grvb = 0
endin
</CsInstruments>
<CsScore>
// TRAPPED IN CONVERT
// Richard Boulanger
// i9: p4=delsnd,p5=frq,p6=amp,p7=rvbsnd,p8=rndamp,p9=rndfrq
// i98: p2=strt,p3=dur
// i99: p4=pancps
// FUNCTIONS

i 98 0 30
i 99 0 30 4

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0.0  5 36 100
i 1 5.5  5 43 90
i 1 11.0 5 48 95
i 1 16.5 5 60 85
i 1 22.0 5 36 80
i 1 22.0 5 43 80
</CsScore>
</CsoundSynthesizer>
