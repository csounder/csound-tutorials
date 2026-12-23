<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 802-modern.csd: A Library of Instruments
// Michael Gogins. From The Csound Book, CD-ROM chapter 8. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i        = ftgen(1, 0, 4096, 10, 1)  // sine wave
Flute@global:i       = ftgen(2, 0, 4096, 10, 1, .2, .08, .07)  // flute-like
Five@global:i        = ftgen(3, 0, 4096, 10, 1, .4, .2, .1, .1, .05)  // five partials
Hump@global:i        = ftgen(4, 0, 512, 7, 0, 1, 0, 49, .2, 90, .6, 40, .99, 25, .9, 45, .5, 50, .25, 50, .12, 50, .06, 50, .02, 62, 0)  // envelope for the shimmer
Portamento@global:i  = ftgen(32, 0, 512, -7, -1, 150, .1, 110, 0, 252, 0)  // portamento
Beats@global:i       = ftgen(33, 0, 1024, 10, .3, 0, 0, 0, .1, .1, .1, .1, .1, .1)  // partials for the beating oscillators
Cosine@global:i      = ftgen(34, 0, 8192, 9, 1, 1, 90)  // cosine for gbuzz
Cosine2@global:i     = ftgen(42, 0, 8193, 11, 1)  // cosine
Bessel@global:i      = ftgen(43, 0, 8192, -12, 20)  // logarithm of a Bessel function
Harpsichord@global:i = ftgen(46, 0, 2049, 7, -1, 1024, 1, 1024, -1)  // triangle

instr 1                          // nelson marimba
  freq:i = cpsoct(p4)
  att:i = 0.02
  rel:i = p3
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  amp:i = ampdb(p5) * 8.159e-05  // scaled to a full scale of 1
  formant1:k = freq / 2.1
  formant2:k = formant1 * 2.1
  formant3:k = formant2 * 2.1
  k1:k = expseg:k(0.000001, att, amp, rel, 0.000001)
  k25:k = linseg:k(1, att, 1, rel, 4)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, att, 3, rel, 2)
  a1:a = gbuzz(k1, freq, k10, 0, 35, 42)
  a2:a = reson(a1, formant1, formant1 * 0.05, 1)
  a3:a = reson(a1, formant2, formant2 * 0.05, 1)
  a4:a = reson(a1, formant2, formant2 * 0.05, 1)
  a8:a = balance2(a4, a1)
  outch 1, a8 * (1 - p6) / 2, 2, a8 * (1 + p6) / 2
endin

instr 2                          // plucked string
  att:i = 0.012
  rel:i = 0.075
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 0.0001272  // scaled to a full scale of 1
  env:k = expseg:k(0.00001, att, amp, sus, amp, rel, 0.00001)
  sig1:a = pluck(1, freq, freq * 1.002, 0, 1)
  sig2:a = pluck(1, freq * 1.003, freq, 0, 1)
  pluckout:a = (sig1 + sig2) * env
  outch 1, pluckout * (1 - p6) / 2, 2, pluckout * (1 + p6) / 2
endin

instr 3                          // plucked string filtered
  att:i = 0.02
  rel:i = 0.075
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 2.822e-05  // scaled to a full scale of 1
  env:k = expseg:k(0.00001, att, amp, sus, amp, rel, 0.00001)
  sig1:a = pluck(1, freq, freq * 1.002, 0, 6)
  sig2:a = pluck(1, freq * 1.003, freq, 0, 6)
  pluckout:a = (sig1 + sig2) * env * 7.5257
  outch 1, pluckout * (1 - p6) / 2, 2, pluckout * (1 + p6) / 2
endin

instr 4                          // fitch marimba
  amp:i = ampdb(p5) * 0.0001256  // scaled to a full scale of 1
  i1:i = cpsoct(p4)
  ip6:i = 0.15
  i2:i = log(i1) / 10.0 - ip6
  cosinetable:i = 34
  if p3 > 0.06 goto longenvelope
  p3 = 0.06
longenvelope:
  k1:k = expseg:k(0.0001, 0.03, amp, p3 - 0.03, 0.001)
  k25:k = linseg:k(1, 0.03, 1, p3 - 0.03, 3)
  k1 = k25 * k1
  k10:k = linseg:k(2.25, 0.03, 3, p3 - 0.03, 2)
  a1:a = gbuzz(k1, i1, k10, 0, 35, cosinetable)
  a2:a = reson(a1, 500, 50, 1)
  a3:a = reson(a2, 1500, 100, 1)
  a4:a = reson(a3, 2500, 150, 1)
  a5:a = reson(a4, 3500, 150, 1)
  a6:a = balance2(a5, a1)
  i6:i = ip6
  outch 1, a6 * (1 - p6) / 2, 2, a6 * (1 + p6) / 2
endin

instr 5                          // risset pseudo-flanger
  att:i = 0.015
  decay:i = 0.5
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 1.06e-05   // scaled to a full scale of 1
  offset:i = 0.04
  i1:i = offset
  i2:i = 2 * offset
  i3:i = 3 * offset
  i4:i = 4 * offset
  env:a = linen:a(amp, att, p3, decay)
  a1:a = oscili:a(env, freq, 33)
  a2:a = oscili:a(env, freq + i1, 33)
  a3:a = oscili:a(env, freq + i2, 33)
  a4:a = oscili:a(env, freq + i3, 33)
  a5:a = oscili:a(env, freq + i4, 33)
  a6:a = oscili:a(env, freq - i1, 33)
  a7:a = oscili:a(env, freq - i2, 33)
  a8:a = oscili:a(env, freq - i3, 33)
  a9:a = oscili:a(env, freq - i4, 33)
  sig:a = a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin

instr 6                          // kelley harpsichord
  duration:i = p3
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 7.052e-05  // scaled to a full scale of 1
  env:k = expon:k(amp, duration, 1 / 32768)
  apluck:a = pluck(amp, freq, freq, 0, 1)
  harp:a = oscili:a(env, freq, 46)
  sig:a = apluck + harp
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin

instr 7                          // schottstaedt FM string
  rise:i = 0.2
  decay:i = 0.2
  vibdel:i = 0.4
  vibwth:i = 0.01
  vibrte:i = 5
  ifc:i = cpsoct(p4)
  amp:i = ampdb(p5) * 4.353e-05  // scaled to a full scale of 1
  fm1:i = ifc
  fm2:i = ifc * 3
  fm3:i = ifc * 4
  ndx1:i = 7.5 / log(ifc)
  ndx2:i = 15 / sqrt(ifc)
  ndx3:i = 1.25 / sqrt(ifc)
  vib:k init 0
  timout 0, vibdel, transient
  vbctl:k = linen:k(1, 0.5, p3 - vibdel, 0.1)
  krnd:k = randi:k(0.005, 11)
  vib = oscili:k(vbctl * vibwth + krnd, vibrte * vbctl, 1)
transient:
  timout 0.2, p3, sound
  trans:k = linseg:k(1, 0.2, 0, 1, 0)
  anoise:a = randi:a(trans / 32768, 0.4 * ifc)
  ttack:a = oscili:a(anoise, 2000, 1)
sound:
  mod1:a = oscili:a(fm1 * (ndx1 + trans), fm1, 1)
  mod2:a = oscili:a(fm2 * (ndx2 + trans), fm2, 1)
  mod3:a = oscili:a(fm3 * (ndx3 + trans), fm3, 1)
  env:a = linen:a(amp + ttack, rise, p3, decay)
  sig:a = oscili:a(env, (ifc + mod1 + mod2 + mod3) * (1 + vib), 1)
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin

instr 8                          // FM very high ratio
  car:i = 2
  ratio:i = 2.5
  fmamp:i = 8
  ndx:i = 6
  att:i = 0.02
  rel:i = 0.05
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  freqb:i = freq * 1.003
  carb:i = car * 1.004
  amp:i = ampdb(p5) * 2.254e-05  // scaled to a full scale of 1
  indenv:k = expseg:k(0.000001, att, 1, sus, 0.125, rel, 0.000001)
  index:k = indenv * ndx * fmamp
  outa:a = foscili(amp, freq, car, ratio, ndx, 1)
  outb:a = foscili(amp, freqb, carb, ratio, ndx, 1)
  fmout:a = (outa + outb) * indenv * 2.565
  outch 1, fmout * (1 - p6) / 2, 2, fmout * (1 + p6) / 2
endin

instr 9                          // guitar
  att:i = 0.015
  rel:i = 0.065
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  iamp:i = ampdb(p5) * 0.0001599 // scaled to a full scale of 1
  kamp:k = linseg:k(0.0, att, iamp, sus, iamp, rel, 0.0)
  sig:a = pluck(kamp, freq, freq, 0, 1)
  af1:a = reson(sig, 110, 80)
  af2:a = reson(sig, 220, 100)
  af3:a = reson(sig, 440, 80)
  aout:a = balance2(0.6 * af1 + af2 + 0.6 * af3 + 0.4 * sig, sig)
  outch 1, aout * (1 - p6) / 2, 2, aout * (1 + p6) / 2
endin

instr 10                         // guitar harmonics
  att:i = 0.015
  rel:i = 0.02
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  iamp:i = ampdb(p5) * 0.0002811 // scaled to a full scale of 1
  kamp:k = linseg:k(0.0, att, iamp, sus, iamp, rel, 0.0)
  sig:a = pluck(kamp, freq, freq, 0, 6)
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin

instr 11                         // risset waveshaper
  att:i = 0.015
  rel:i = 0.03
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 1.132e-05  // scaled to a full scale of 1
  i1:i = 1 / p3
  i2:i = freq
  a1:a = oscili:a(amp, i1, 2)
  a2:a = oscili:a(a1, i2, 1)
  a3:a = linenr:a(1, att, rel, 0.01)
  a4:a = oscili:a(a3, i2 * 0.7071, 1)
  a5:a = a4 * a4
  a6:a = a5 * a4
  a7:a = a5 * a5
  a8:a = a7 * a4
  a9:a = a6 * a6
  a10:a = a9 * a4
  a11:a = a10 * a4
  a12:a = a11 * a4
  a13:a = 1 + 0.841 * a4 - 0.707 * a5 - 0.595 * a6 + 0.5 * a7 + 0.42 * a8 - 0.354 * a9 - 0.297 * a10 + 0.25 * a11 + 0.21 * a12
  a14:a = a13 * a2 * 5.06
  outch 1, a14 * (1 - p6) / 2, 2, a14 * (1 + p6) / 2
endin

instr 12                         // nelson shimmer
  duration:i = p3
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 0.0001063  // scaled to a full scale of 1
  power:i = 3
  k1:k = linseg:k(0, duration / 2, amp, duration / 2, 0)
  k2:k = randi:k(2, 25)
  k3:k = oscili:k(0.03, 4 + k2, 1)
  a1:a = gbuzz(0.33 + k3, freq, power, 1, 50, 4)
  k4:k = randi:k(1.2, 15)
  k5:k = oscili:k(0.03, 4 + k2, 1)
  a2:a = gbuzz(0.33 + k5, freq + (freq * 0.02), power, 1, 50, 4)
  k6:k = randi:k(1.5, 20)
  k7:k = oscili:k(0.03, 4 + k2, 1)
  a3:a = gbuzz(0.33 + k7, freq - (freq * 0.021), power, 1, 50, 4)
  a4:a = (a1 + a2 + a3) * k1
  outch 1, a4 * (1 - p6) / 2, 2, a4 * (1 + p6) / 2
endin

instr 13                         // chowning soprano
  att:i = 0.02
  rel:i = 0.1
  sus:i = p3 - (att + rel)
  if sus > 0 goto longenvelope
  sus = 0
  p3 = att + sus + rel
longenvelope:
  freq:i = cpsoct(p4)
  amp:i = ampdb(p5) * 1.497e-05  // scaled to a full scale of 1
  i7:i = freq
  i2:i = i7 * 7                  // old p6.
  i2 = (i2 / i7) + 0.5
  i2 = int(i2)
  i3:i = 0.009                   // old p7.
  i4:i = p4 / 150                // old p8.
  i5:i = p4 / 6 * 0.4            // .09 = old p9.
  i6:i = p4 / 5 + 1              // old p10.
  i8:i = i5 / i4
  i9:i = exp(1.5 * log(amp))
  i10:i = 0.00311 * log(freq)
  i11:i = sqrt(amp)
  i12:i = (1 - i3) * i11
  i13:i = i4 * i7
  i14:i = i9 * i3
  a1:a = linen:a(i12, 0.1, p3, 0.08)
  a2:a = oscili:a(i13, i7, 3)
  a8:a = i7 + a2
  a4:a = linen:a(i10, 0.6, p3, 0.1)
  a4 = oscili:a(a4, i6, 3)
  a5:a = randi:a(i10, 15)
  a6:a = linseg:a(-0.03, 0.07, 0.03, 0.03, 0, p3 - rel, 0)
  a6 = a4 + a5 + a6 + 1.
  a1 = oscili:a(a1, (a8 + a2) * a6, 3)
  a7:a = (a2 * i8) + i2
  a3:a = linseg:a(0, 0.07, 0.1, 0.03, 1., p3 - 0.18, 1, 0.02, 0.1, 0.06, 0)
  a3 = a3 * (i9 * i3)
  a3 = oscili:a(a3, a7 * a6, 3)
  sig:a = (a1 + a3) * amp * 14.0350
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin

instr 14                         // kung FM modulated left and right detuned chorusing
  amp:i = ampdb(p5) * 5.24e-05   // scaled to a full scale of 1
  pp6:i = p6
  pp6 = 0.75 - pp6
  att:i = 0.05
  rel:i = 0.1
  if p3 > 0.15 goto longenvelope
  p3 = 0.15
longenvelope:
  att = p3 / 3
  sus:i = p3 / 3
  rel = p3 - (att + sus)
  ip6:i = 0.3
  ip7:i = 2.2
  shift:i = 8.0 / 1200.0
  pch:i = cpsoct(p4)
  oct:i = p4
  kadsr:k = linseg:k(0, att, 1, sus, 1, rel, 0)
  modi:k = linseg:k(0, att, 5, sus, 3, rel, 0)
  modr:k = linseg:k(ip6, p3, ip7) // r moves from IP6 to IP7 in p3 secs.
  a1:a = modi * (modr - 1 / modr) / 2
  a1ndx:a = abs(a1 * 2 / 20)     // A1*2 is argument normalized from 0-1.
  a2:a = modi * (modr + 1 / modr) / 2
  a3:a = tablei:a(a1ndx, 43, 1)  // look up table is in F43, normalized indx.
  ao1:a = oscili:a(a1, pch, 42)  // cosine
  a4:a = exp(-0.5 * a3 + ao1)
  ao2:a = oscili:a(a2 * pch, pch, 42) // cosine
  outl:a = oscili:a(amp * kadsr * a4, ao2 + cpsoct(oct + shift), 1) // final output left
  outr:a = oscili:a(amp * kadsr * a4, ao2 + cpsoct(oct - shift), 1) // final output right
  outch 1, outl * (1 - p6) / 2, 2, outr * (1 + p6) / 2
endin

instr 15                         // morrill FM trumpet
  duration:i = p3
  car1:i = cpsoct(p4)
  amp:i = ampdb(p5) * 3.516e-05  // scaled to a full scale of 1
  car2:i = 1500
  ndx1:i = 2.66
  ndx2:i = 1.8
  imod:i = car1
  ratio:i = ndx2 / ndx1
  vibwid:i = 0.007
  randev:i = 0.007
  fqr:i = 125
  vibrate:i = 7
  portdev:i = 0.03
  width:k = linseg:k(0, 0.6, vibwid, duration - 0.6 - 0.2, vibwid, 0.2, 0)
  kv1:k = randi:k(randev, fqr)
  kv2:k = oscili:k(width, vibrate, 1)
  kv3:k = oscili:k(portdev, 1 / duration, 32)
  vib:k = (1 + kv1) * (1 + kv2) * (1 + kv3)
  dynamic:k = linseg:k(0, 0.03, 1, duration - 0.03 - 0.01, 0.9, 0.01, 0)
  amod:a = oscili:a(dynamic * imod * ndx1, imod * vib, 1)
  amp1:k = linseg:k(0, 0.03, 1, duration - 0.03 - 0.15, 0.9, 0.15, 0)
  a1:a = oscili:a(amp1 * amp, amod + (car1 * vib), 1)
  amp2:k = linseg:k(0, 0.03, 1, duration - 0.03 - 0.3, 0.9, 0.3, 0)
  a2:a = oscili:a(amp2 * amp * 0.2, ((amod * ratio) + (car2 * vib)), 1)
  sig:a = a1 + a2
  outch 1, sig * (1 - p6) / 2, 2, sig * (1 + p6) / 2
endin
</CsInstruments>
<CsScore>
// INSTRUMENT 1: NELSON MARIMBA
//ins  strt  dur   octave   dB  pan
i 1    0     0.75  8.08333  74  -0.3
i 1    0.36  0.75  7.5      74  -0.3
i 1    0.73  0.75  7.75     74  -0.3
i 1    1.1   0.75  8.08333  74  -0.3
i 1    1.46  1     8.16667  74  -0.3
i 1    1.83  0.25  8.08333  74  -0.3
i 1    2.01  0.25  7.91667  74  -0.3
i 1    2.19  1.6   7.75     74  -0.3
i 1    2.19  1.6   6.75     74  -0.3

// INSTRUMENT 2: PLUCKED STRING
//ins  strt  dur   octave   dB  pan
i 2    4.2   0.75  8.08333  74  0.3
i 2    4.56  0.75  7.5      74  0.3
i 2    4.93  0.75  7.75     74  0.3
i 2    5.3   0.75  8.08333  74  0.3
i 2    5.66  1     8.16667  74  0.3
i 2    6.03  0.25  8.08333  74  0.3
i 2    6.21  0.25  7.91667  74  0.3
i 2    6.39  1.6   7.75     74  0.3
i 2    6.39  1.6   6.75     74  0.3

// INSTRUMENT 3: PLUCKED STRING FILTERED
//ins  strt   dur   octave   dB  pan
i 3    8.4    0.75  8.08333  74  -0.3
i 3    8.76   0.75  7.5      74  -0.3
i 3    9.13   0.75  7.75     74  -0.3
i 3    9.5    0.75  8.08333  74  -0.3
i 3    9.86   1     8.16667  74  -0.3
i 3    10.23  0.25  8.08333  74  -0.3
i 3    10.41  0.25  7.91667  74  -0.3
i 3    10.59  1.6   7.75     74  -0.3
i 3    10.59  1.6   6.75     74  -0.3

// INSTRUMENT 4: FITCH MARIMBA
//ins  strt   dur   octave   dB  pan
i 4    12.6   0.75  8.08333  74  0.3
i 4    12.96  0.75  7.5      74  0.3
i 4    13.33  0.75  7.75     74  0.3
i 4    13.7   0.75  8.08333  74  0.3
i 4    14.06  1     8.16667  74  0.3
i 4    14.43  0.25  8.08333  74  0.3
i 4    14.61  0.25  7.91667  74  0.3
i 4    14.79  1.6   7.75     74  0.3
i 4    14.79  1.6   6.75     74  0.3

// INSTRUMENT 5: RISSET PSEUDO-FLANGER
//ins  strt   dur   octave   dB  pan
i 5    16.8   0.75  8.08333  74  -0.3
i 5    17.16  0.75  7.5      74  -0.3
i 5    17.53  0.75  7.75     74  -0.3
i 5    17.9   0.75  8.08333  74  -0.3
i 5    18.26  1     8.16667  74  -0.3
i 5    18.63  0.25  8.08333  74  -0.3
i 5    18.81  0.25  7.91667  74  -0.3
i 5    18.99  1.6   7.75     74  -0.3
i 5    18.99  1.6   6.75     74  -0.3

// INSTRUMENT 6: KELLEY HARPSICHORD
//ins  strt   dur   octave   dB  pan
i 6    21     0.75  8.08333  74  0.3
i 6    21.36  0.75  7.5      74  0.3
i 6    21.73  0.75  7.75     74  0.3
i 6    22.1   0.75  8.08333  74  0.3
i 6    22.46  1     8.16667  74  0.3
i 6    22.83  0.25  8.08333  74  0.3
i 6    23.01  0.25  7.91667  74  0.3
i 6    23.19  1.6   7.75     74  0.3
i 6    23.19  1.6   6.75     74  0.3

// INSTRUMENT 7: SCHOTTSTAEDT FM STRING
//ins  strt   dur   octave   dB  pan
i 7    25.2   0.75  8.08333  74  -0.3
i 7    25.56  0.75  7.5      74  -0.3
i 7    25.93  0.75  7.75     74  -0.3
i 7    26.3   0.75  8.08333  74  -0.3
i 7    26.66  1     8.16667  74  -0.3
i 7    27.03  0.25  8.08333  74  -0.3
i 7    27.21  0.25  7.91667  74  -0.3
i 7    27.39  1.6   7.75     74  -0.3
i 7    27.39  1.6   6.75     74  -0.3

// INSTRUMENT 8: FM VERY HIGH RATIO
//ins  strt   dur   octave   dB  pan
i 8    29.4   0.75  8.08333  74  0.3
i 8    29.76  0.75  7.5      74  0.3
i 8    30.13  0.75  7.75     74  0.3
i 8    30.5   0.75  8.08333  74  0.3
i 8    30.86  1     8.16667  74  0.3
i 8    31.23  0.25  8.08333  74  0.3
i 8    31.41  0.25  7.91667  74  0.3
i 8    31.59  1.6   7.75     74  0.3
i 8    31.59  1.6   6.75     74  0.3

// INSTRUMENT 9: GUITAR
//ins  strt   dur   octave   dB  pan
i 9    33.6   0.75  8.08333  74  -0.3
i 9    33.96  0.75  7.5      74  -0.3
i 9    34.33  0.75  7.75     74  -0.3
i 9    34.7   0.75  8.08333  74  -0.3
i 9    35.06  1     8.16667  74  -0.3
i 9    35.43  0.25  8.08333  74  -0.3
i 9    35.61  0.25  7.91667  74  -0.3
i 9    35.79  1.6   7.75     74  -0.3
i 9    35.79  1.6   6.75     74  -0.3

// INSTRUMENT 10: GUITAR HARMONICS
//ins  strt   dur   octave   dB  pan
i 10   37.8   0.75  8.08333  74  0.3
i 10   38.16  0.75  7.5      74  0.3
i 10   38.53  0.75  7.75     74  0.3
i 10   38.9   0.75  8.08333  74  0.3
i 10   39.26  1     8.16667  74  0.3
i 10   39.63  0.25  8.08333  74  0.3
i 10   39.81  0.25  7.91667  74  0.3
i 10   39.99  1.6   7.75     74  0.3
i 10   39.99  1.6   6.75     74  0.3

// INSTRUMENT 11: RISSET WAVESHAPER
//ins  strt   dur   octave   dB  pan
i 11   42     0.75  8.08333  74  -0.3
i 11   42.36  0.75  7.5      74  -0.3
i 11   42.73  0.75  7.75     74  -0.3
i 11   43.1   0.75  8.08333  74  -0.3
i 11   43.46  1     8.16667  74  -0.3
i 11   43.83  0.25  8.08333  74  -0.3
i 11   44.01  0.25  7.91667  74  -0.3
i 11   44.19  1.6   7.75     74  -0.3
i 11   44.19  1.6   6.75     74  -0.3

// INSTRUMENT 12: NELSON SHIMMER
//ins  strt   dur   octave   dB  pan
i 12   46.2   0.75  8.08333  74  0.3
i 12   46.56  0.75  7.5      74  0.3
i 12   46.93  0.75  7.75     74  0.3
i 12   47.3   0.75  8.08333  74  0.3
i 12   47.66  1     8.16667  74  0.3
i 12   48.03  0.25  8.08333  74  0.3
i 12   48.21  0.25  7.91667  74  0.3
i 12   48.39  1.6   7.75     74  0.3
i 12   48.39  1.6   6.75     74  0.3

// INSTRUMENT 13: CHOWNING SOPRANO
//ins  strt   dur   octave   dB  pan
i 13   50.4   0.75  8.08333  74  -0.3
i 13   50.76  0.75  7.5      74  -0.3
i 13   51.13  0.75  7.75     74  -0.3
i 13   51.5   0.75  8.08333  74  -0.3
i 13   51.86  1     8.16667  74  -0.3
i 13   52.23  0.25  8.08333  74  -0.3
i 13   52.41  0.25  7.91667  74  -0.3
i 13   52.59  1.6   7.75     74  -0.3
i 13   52.59  1.6   6.75     74  -0.3

// INSTRUMENT 14: KUNG FM MODULATED LEFT AND RIGHT DETUNED CHORUSING
//ins  strt   dur   octave   dB  pan
i 14   54.6   0.75  8.08333  74  0.3
i 14   54.96  0.75  7.5      74  0.3
i 14   55.33  0.75  7.75     74  0.3
i 14   55.7   0.75  8.08333  74  0.3
i 14   56.06  1     8.16667  74  0.3
i 14   56.43  0.25  8.08333  74  0.3
i 14   56.61  0.25  7.91667  74  0.3
i 14   56.79  1.6   7.75     74  0.3
i 14   56.79  1.6   6.75     74  0.3

// INSTRUMENT 15: MORRILL FM TRUMPET
//ins  strt   dur   octave   dB  pan
i 15   58.8   0.75  8.08333  74  -0.3
i 15   59.16  0.75  7.5      74  -0.3
i 15   59.53  0.75  7.75     74  -0.3
i 15   59.9   0.75  8.08333  74  -0.3
i 15   60.26  1     8.16667  74  -0.3
i 15   60.63  0.25  8.08333  74  -0.3
i 15   60.81  0.25  7.91667  74  -0.3
i 15   60.99  1.6   7.75     74  -0.3
i 15   60.99  1.6   6.75     74  -0.3
</CsScore>
</CsoundSynthesizer>
