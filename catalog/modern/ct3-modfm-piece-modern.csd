<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-modfm-piece-modern.csd: Modified FM
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)
Tab3@global:i = ftgen(3, 0, 131072, "exp", 0, -14, 1)
Tab101@global:i = ftgen(101, 0, 4, -2, 800, 325, 350, 450)
Tab102@global:i = ftgen(102, 0, 4, -2, 1150, 700, 2000, 800)
Tab103@global:i = ftgen(103, 0, 4, -2, 2900, 2700, 2800, 2830)
Tab104@global:i = ftgen(104, 0, 4, -2, 3900, 3800, 3600, 3800)
Tab112@global:i = ftgen(112, 0, 4, -2, -6, -16, -20, -11)
Tab113@global:i = ftgen(113, 0, 4, -2, -32, -35, -15, -22)
Tab114@global:i = ftgen(114, 0, 4, -2, -20, -40, -40, -22)
Tab115@global:i = ftgen(115, 0, 4, -2, -50, -60, -56, -50)
Tab121@global:i = ftgen(121, 0, 4, -2, 80, 50, 60, 70)
Tab122@global:i = ftgen(122, 0, 4, -2, 90, 60, 90, 80)
Tab123@global:i = ftgen(123, 0, 4, -2, 120, 170, 100, 100)
Tab124@global:i = ftgen(124, 0, 4, -2, 130, 180, 150, 130)
Tab125@global:i = ftgen(125, 0, 4, -2, 140, 200, 200, 135)
Tab2@global:i = ftgen(2, 0, 8, -2, 0, 5, 10, 0, 9, 2, 7, 5)

grev1@global:a init 0
grev2@global:a init 0

opcode ModFM(acos:a, aph:a, amp:k, kfo:k, kfc:k, kbw:k, itab:i):a

  itm:i = 14
  cor:i = 4.*exp(-1)

  trig:k = changed(kbw)
  if trig == 1 then
  k2:k = exp(-kfo / (0.29 * kbw * cor))
  kg2:k = 2 * sqrt(k2) / (1.-k2)
  ndx:k = kg2 * kg2 / 2.
  endif

  kf:k = kfc / kfo
  fin:k = int(kf)
  ka:k = kf - fin
  aexp:a = table:a(ndx * (1 - acos) / itm, 3, 1)

  off:i = 0.25
  cos1:a = tablei:a(aph * fin, itab, 1, off, 1)
  cos2:a = tablei:a(aph * (fin + 1), itab, 1, off, 1)
  sig:a = (ka * cos2 + (1 - ka) * cos1) * aexp

  xout sig * amp

endop

instr 7

  iol:i = 30                                      // max overlaps
  ifun:i = p5                                     // fundamental 1
  amp:i = p4 * 0.6                                // overall amp
  secs:i = p3                                     // note duration in secs
  rshape:i = 13                                   // envlpx rise shape
  sine:i = 11                                     // sinewave
  txshape:i = 12                                  // FOF granules tex shape

  seed 0
  dtu:i = gauss:i(ifun / 100)
  ndx:k = phasor:k(ifun / 50 + dtu, p6 * 2)

  form1:k = tablei:k(ndx, 101, 1, 0, 1)           // 5 formant regions
  form2:k = tablei:k(ndx, 102, 1, 0, 1)
  form3:k = tablei:k(ndx, 103, 1, 0, 1)
  form4:k = tablei:k(ndx, 104, 1, 0, 1)

  // formant amplitudes
  af2:k = tablei:k(ndx, 112, 1, 0, 1)
  af3:k = tablei:k(ndx, 113, 1, 0, 1)
  af4:k = tablei:k(ndx, 114, 1, 0, 1)
  af5:k = tablei:k(ndx, 115, 1, 0, 1)

  scal:k = 1 / (1 + ampdb(af3) + ampdb(af2) + ampdb(af4) + ampdb(af5)) // scale output

  bw1:k = tablei:k(ndx, 121, 1, 0, 1)
  bw2:k = tablei:k(ndx, 122, 1, 0, 1)
  bw3:k = tablei:k(ndx, 123, 1, 0, 1)
  bw4:k = tablei:k(ndx, 124, 1, 0, 1)
  bw5:k = tablei:k(ndx, 125, 1, 0, 1)

  ivib:i = 0.9 * log(ifun)                        // vibrato intensity

  kvib:k = ivib * 0.5

  // jitter & vibr
  kj:k = randi:k(kvib, 15, 2)
  kv:k = linen:k(1, 1, p3, 1)
  iph:i = rnd31:i(1, 0)
  kv = oscili:k(kvib * kv, 3.8 + kv, 1, iph)

  // fundamental + jitter + vibr

  kfun:k = (cpspch(ifun) + kj + kv + dtu)
  adj:i = 1.5
  adj2:i = 2

  aph:a = phasor:a(kfun)
  acos:a = tablei:a(aph, 1, 1, 0.25, 1)

  if form1 <= kfun then
  form1 = kfun
  endif

  a1:a = ModFM(acos, aph, 1, kfun, form1, bw1, 1)
  a2:a = ModFM(acos, aph, ampdb(af2), kfun, form2, bw2 * adj, 1)
  a3:a = ModFM(acos, aph, ampdb(af3), kfun, form3, bw3 * adj2, 1)
  a4:a = ModFM(acos, aph, ampdb(af4), kfun, form4, bw4 * adj2, 1)
  a5:a = ModFM(acos, aph, ampdb(af5), kfun, 4950, bw5 * adj2, 1)

  env:k = linseg:k(0, p8, amp, p3 - p8 - p9, amp, p9, 0)
  suml:a = (a3 + a4 + a5 + a2 + a1) * scal * env  // mix all formant regions

  suml = dcblock(suml)
  suml = delay(suml, rnd(0.005))
  grev1 = suml * p7 + grev1
  grev2 = suml * p7 + grev2

  outs (suml * (1 - p7)) / 32768, (suml * (1 - p7)) / 32768

endin

instr 1

  iamp:i = p4
  low:i = cpspch(p5)
  speed:i = p6
  bas:i = speed / 8
  itm:i = 14
  cor:i = log(2)
  off:i = 0.25

  kph:k = phasor:k(bas / 16)
  mod:k = tablei:k(kph * 1.1, 1, 1, p8, 1)
  mod = ((mod + 1) / 2) * low * 17 + low * 3

  frq:k = table:k(kph, 2, 1, 0, 1)
  frq = pow:k(2, frq / 12)
  kfo:k = frq * low

  kint:k = table:k(kph * 16.1, 2, 1, 0, 1)
  kint = pow:k(2, kint / 12)

  k1:k = phasor:k(-speed)
  fade:k = linseg:k(0, 3, 1, p3 - 6, 1, 3, 0)
  kamp:k = portk(k1 * iamp * fade, 0.05)

  aph:a = phasor:a(kfo * kint)
  acos:a = tablei:a(aph, 1, 1, off, 1)
  sig:a = ModFM(acos, aph, kamp, kfo, mod, (mod - kfo) * 2, 1)

  outs (sig * (1 - p7)) / 32768, (sig * p7) / 32768

endin

instr 200

  rev1:a, rev2:a freeverb grev1, grev2, 0.3, 0.3
  outs rev1 / 32768, rev2 / 32768

  grev2 = 0
  grev1 = 0
endin
</CsInstruments>
<CsScore>
t 0 90
i 200 0 60

i 1 0 57 10000 7.00 8     0    0.75
i 1 0 58 10000 6.00 8.025 0.25 0.75
i 1 0 59 10000 8.00 8.05  0.5  0.75
i 1 0 61 10000 6.00 8.075 0.75 0.75
i 1 0 63 10000 7.00 8.1   1    0.75

i 1 30 36 10000 5.00 8     0    0
i 1 30 30 10000 6.00 8.025 0.25 0.25
i 1 30 30 10000 7.00 8.05  0.5  0.5
i 1 30 30 10000 6.00 8.075 0.75 0.75
i 1 30 30 10000 5.00 8.1   1    0

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

i 7 20 23 10000 9.00 0.1 0.5 5 5
i 7 20 23 10000 9.05 0.2 0.5 . .
i 7 42 22 20000 8.10 0.1 0.8 2 1
i 7 59 1  12000 8.00 0.2 0.6 . .

e 6
</CsScore>
</CsoundSynthesizer>
