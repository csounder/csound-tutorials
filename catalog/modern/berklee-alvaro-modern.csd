<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-alvaro-modern.csd: Piece with a Phasing Synth
// Alvaro. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab81@global:i = ftgen(81, 0, 512, 10, 1)
Tab82@global:i = ftgen(82, 0, 513, 7, 0, 513, 1)
Tab83@global:i = ftgen(83, 0, 513, 7, 1, 513, 0)
Tab84@global:i = ftgen(84, 0, 513, 5, 0.01, 513, 1)
Tab85@global:i = ftgen(85, 0, 513, 5, 1, 513, 0.01)
Tab86@global:i = ftgen(86, 0, 513, 7, 1, 513, 1)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1)
Tab30@global:i = ftgen(30, 0, 4097, 20, 2, 1)
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .9, 0, .8, 0, .7, 0, .6, 0, .5, 0, .4, 0, .3, 0, .2, 0, .1)
Tab21@global:i = ftgen(21, 0, 512, 5, 1, 456, .0001)
Tab95@global:i = ftgen(95, 0, 512, 10, 1)
Tab94@global:i = ftgen(94, 0, 512, 7, 0, 64, 1, 16, 0)
Tab93@global:i = ftgen(93, 0, 513, 5, .05, 512, 1)
Tab92@global:i = ftgen(92, 0, 129, 7, -1, 129, 1)
Tab91@global:i = ftgen(91, 0, 129, 7, 1, 129, -1)
Tab2@global:i = ftgen(2, 0, 512, 10, 1)
Tab104@global:i = ftgen(104, 0, 513, 13, 1, 1, 0, 1, -.8, 0, .6, 0, 0, 0, .4, 0, 0, 0, 0, .1, -.2, -.3, .5)
Tab5@global:i = ftgen(5, 0, 257, 4, 104, 1)
Tab4@global:i = ftgen(4, 0, 513, 13, 1, 1, 0, 0, 0, -.1, 0, .3, 0, -.5, 0, .7, 0, -.9, 0, 1, 0, -1, 0)

// reverb initialization

grvbsig@global:a init 0

// ratchet

instr 1
  icf:i = cpspch(p5)
  ifc:i = (p10 == 0 ? sr / 4 : p10)    // HP cutoff default: SR/4
  iq:i = (p11 == 0 ? 1 : p11)          // filter q can't be zero
  ibw:i = icf / iq

  gate:k = oscili:k(1, p6, p7, 0)
  env:k = oscil1i(0, 1, p3, p8)
  kpan:k = oscil1i(0, 0.5, p3, p9)
  kpan = 0.5 + kpan

  anoise:a = rand:a(p4)
  sig:a = reson(anoise, cpspch(p5), ibw, 2) // band pass...
  sig = atone(sig, ifc)                // ...then high pass...
  sig = atone(sig, ifc)                // ...sharply
  sig = balance(sig, anoise)

  sig = sig * gate * env               // apply env after balance
  left:k = sqrt(kpan)
  right:k = sqrt(1 - kpan)
  outs (sig * left) / 42556, (sig * right) / 42556

  grvbsig = grvbsig + (sig * 0.2)

endin

// bass 01
instr 5

  amp:i = ampdb(p4)                    // p4=ambdb
  note:i = cpspch(p5)                  // p5=oct.pitch
  onecycl:i = 1 / p3

  k1:k = oscil:k(amp, onecycl, 21)
  a1:a = oscil:a(k1, note, 1)

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 42556, right / 42556

endin

// phasing synth

instr 77

  amp:i = ampdb(p4)
  note:i = cpspch(p5)

  k1:k = linen:k(amp, p6, p3, p7)

  a1:a = oscil:a(k1 * 0.18, note, 1)
  a2:a = oscil:a(k1 * 0.18, note * 1.008, 3, 0.02)
  a3:a = oscil:a(k1 * 0.18, note * 0.992, 1, 0.04)
  a4:a = oscil:a(k1 * 0.18, note * 2, 3, 0.06)
  a5:a = oscil:a(k1 * 0.18, note, 3, 0.08)
  a6:a = oscil:a(k1 * 0.18, note, 1, 0.1)

  osc1:k = oscil:k(10000, 1 / p3, 1)
  osc2:k = oscil:k(10000, 1 / p3, 1, 0.4)
  osc3:k = oscil:k(20000, 1 / p3, 1, 0.8)

  filt:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc1, 1000)
  filt2:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc2, 300)
  filt3:a = butterbp((a1 + a2 + a3 + a4 + a5 + a6), osc3, 20)

  left:a = ((filt + filt2 + filt3) + (a1 + a2 + a3 + a4 + a5 + a6) * 0.5) * p8
  right:a = ((filt + filt2 + filt3) + (a1 + a2 + a3 + a4 + a5 + a6) * 0.5) * (1 - p8)

  outs left / 42556, right / 42556

endin

// heart
instr 04
  anoise:a = randi:a(p4, 360)
  bw1:k = oscil1(p7, p5, p3, p6)
  kbw:k = bw1 + 30
  flt:a = reson(anoise, 0, kbw, 2)
  bal:a = balance(flt, anoise)
  sig:a = linen:a(bal, 0.01, p3, 0.01)
  a1:a = sig

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 42556, right / 42556
endin

// (grain)

instr 6

  amp:i = p4
  atk:i = p13
  dur:i = p3
  rel:i = p14

  k1:k = linen:k(amp, atk, dur, rel)
  a1:a = grain(k1, p5, p6, p7, p8, p9, p10, p11, p12)

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 42556, right / 42556

  grvbsig = grvbsig + (a1 * 0.1)

endin

// (waveshp)

instr 3
  dur:i = p3
  amp:i = p4
  hertz:i = cpspch(p5)

  gate:k = linen:k(1, 0.01, dur, 0.1)  // overall amp envelope
  ctrl:k = linseg:k(0, dur / 2, 0.999, dur / 2, 0)
  index:a = oscili:a(ctrl / 2, hertz, 1)
  signal:a = tablei:a(0.5 + index, 4, 1)
  normal:k = tablei:k(ctrl, 5, 1)      // amp normalization func
  a1:a = signal * normal * amp * gate

  left:a = a1 * 0.5
  right:a = a1 * 0.5

  outs left / 42556, right / 42556
endin

// global reverb

instr 99

  a1:a = reverb2(grvbsig, p4, p5)
  outs a1 / 42556, a1 / 42556

  grvbsig = 0

endin
</CsInstruments>
<CsScore>
// LINEAR RISE
// LINEAR FALL
// EXPONENTIAL RISE
// EXPONENTIAL FALL
// FULL VALUE
// HEART

// (GRAIN)

// ( bass 01, ring mod hi hat, phasing synth)

// (PHASING SYNTH)

// (BASS 01)

// SINE
// GATEFN
// ENVFN (EXP RISE)
// PAN RIGHT FUNC (LIN RISE)
// PAN LEFT FUNC (LIN DECAY)

// (RATCHET)

// SINE
// Transfer func1: h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 h16
// Normalizing function with midpoint bipolar offset:
// (WAVESHP)

// THIS IS FOR REVERB SETTINGS
// p1     p2  p3  p4  p5
//instr strt dur rvbtime hfdif
i 99    0    75  5       .15

//  rachet          p4      p5     p6    p7    p8    p9    p10   p11
//                  amp     pch    lfohz gtfn  envfn panfn ctoff Q
i 1 0   4 18000 7.09  16 94 93 92 0 12
i 1 4   3 18000 10.09 20 94 93 91 0 16
i 1 6   3 18000 11.09 10 94 93 95 0 20
i 1 6   3 18000 10.09 10 94 93 95 0 20
i 1 6.5 3 15000 7.09  16 94 93 92 0 12
i 1 6.9 3 13000 10.09 20 94 93 91 0 16
i 1 62  3 15000 7.09  16 94 93 92 0 12
i 1 64  3 16000 10.09 20 94 93 91 0 16
i 1 66  3 18000 7.09  10 94 93 95 0 20
i 1 68  3 13000 11.09 10 94 93 95 0 20

t 0 60

// BASS 01
i 5 23   3 70 7.03
i 5 23.2 3 77 6.09
i 5 23.4 3 80 6.03
i 5 23.6 3 80 5.03

i 5 23.8 . 80 5.09

i 5 24.2 . 80 5.09
i 5 25.2 . 77 5.09

i 5 26   3  70 7.03
i 5 26.2 3  77 6.09
i 5 26.4 3  80 6.03
i 5 26.6 34 80 5.03

i 5 26.8 4 80 5.09
i 5 27.2 . 80 5.09
i 5 28.2 . 80 5.09
i 5 29.2 . 80 5.09
i 5 29.7 4 77 6.09
i 5 29.8 . 80 5.09
i 5 29.9 4 77 6.09
i 5 30.2 . 80 5.09
i 5 31.2 . 80 5.09
i 5 32.2 . 80 5.09

i 5 32.7 4 77 6.09
i 5 32.8 . 80 5.09
i 5 32.9 4 80 6.09
i 5 33.2 . 80 5.09
i 5 34.2 . 80 5.09
i 5 35.2 . 80 5.09
i 5 35.7 4 80 6.09
i 5 35.8 . 80 5.09
i 5 35.9 4 77 6.09
i 5 36.2 . 80 5.09
i 5 37.2 . 80 5.09
i 5 38.2 . 80 5.09

i 5 38.7 4 81 6.09
i 5 38.8 . 80 5.09
i 5 38.9 4 82 6.09
i 5 39.2 . 80 5.09
i 5 40.2 . 80 5.09
i 5 41.2 . 80 5.09
i 5 41.7 4 80 6.09
i 5 41.8 . 80 5.09
i 5 41.9 4 82 6.09
i 5 42.2 . 80 5.09
i 5 43.2 . 80 5.09
i 5 44.2 . 80 5.09
i 5 44.7 4 80 6.09
i 5 44.8 . 80 5.09
i 5 44.9 4 82 6.09
i 5 45.2 4 80 5.09
i 5 46.2 . 80 5.09
i 5 47.2 . 80 5.09
i 5 47.7 4 80 6.09
i 5 47.8 . 80 5.09
i 5 47.9 4 72 6.09
i 5 48.2 . 70 5.09
i 5 49.2 . 60 5.09
i 5 50   . 60 5.09

// PHASING SYNTH
//ins st dur dB note A R pan
i 77  30 21  63 7.03 3 1 .5  // (Eb)
i 77  30 14  .  7.06 . . .5  // (Gb)
i 77  30 .   .  7.10 . . .5  // (Bb)

i 77 35 11 67 7.01 3 1 .5  // (Db)
i 77 35 .  .  7.05 . . .5  // (F)
i 77 35 .  .  7.08 . . .5  // (Ab)

i 77 34 12 . 8.01 1 . .3  // (Db)

i 77 36 12 70 7.03 . . .6  // (Eb)
i 77 .  .  .  7.06 . . .5  // (Gb)
i 77 .  .  .  7.10 . . .5  // (Bb)
i 77 .  11 70 8.03 1 . .4  // (Eb)

i 77 42 3 70 8.05 . . .5  // (F)

i 77 43 8.5 60 7.03 . . .7  // (Gb)
i 77 43 10  55 7.03 . . .5  // (Eb)
i 77 .  .   .  7.03 . . .5  // (B)
i 77 .  .   45 7.06 . . .6  // (Gb)

// GRAIN

i 6 10 18 2500 22 110 2000 110 .08 10 30 10 4 4

i 6 14 7 100  10 110 300  1760 .08 10 30 10 3 4
i 6 19 8 700  22 440 500  440  .08 10 30 10 3 4
i 6 50 8 300  10 440 300  220  .08 10 30 10 4 4
i 6 55 7 88   10 110 300  3520 .08 10 30 10 4 4
i 6 59 5 2500 22 110 2000 110  .08 10 30 10 3 4

// HEART

i 4 0.0  0.3 18000 40 85 0.02
i 4 1.0  0.3 16000 40 85 0.02
i 4 2.0  0.3 16000 40 85 0.02
i 4 3.0  0.3 16000 40 85 0.02
i 4 4.0  0.3 16000 40 85 0.02
i 4 5.0  0.3 16000 40 85 0.02
i 4 6.0  0.3 16000 40 85 0.02
i 4 7.0  0.3 16000 40 85 0.02
i 4 8.0  0.3 16000 40 85 0.02
i 4 9.0  0.3 16000 40 85 0.02
i 4 10.0 0.3 16000 40 85 0.02

i 4 50.0 0.3 4000  40 85 0.02
i 4 51.0 0.3 7000  40 85 0.02
i 4 52.0 0.3 8000  40 85 0.02
i 4 53.0 0.3 9000  40 85 0.02
i 4 54.0 0.3 9000  40 85 0.02
i 4 55.0 0.3 10000 40 85 0.02
i 4 56.0 0.3 11000 40 85 0.02
i 4 57.0 0.3 12000 40 85 0.02
i 4 58.0 0.3 13000 40 85 0.02
i 4 59.0 0.3 14000 40 85 0.02
i 4 60.0 0.3 14000 40 85 0.02
i 4 61.0 0.3 14000 40 85 0.02
i 4 62.0 0.3 14000 40 85 0.02
i 4 63.0 0.3 14000 40 85 0.02
i 4 64.0 0.3 14000 40 85 0.02
i 4 65.0 0.3 14000 40 85 0.02
i 4 66.0 0.3 14000 40 85 0.02
i 4 67.0 0.3 14000 40 85 0.02
i 4 68.0 0.3 14000 40 85 0.02
i 4 69.0 0.3 14000 40 85 0.02
i 4 70.0 0.3 14000 40 85 0.02

//  WAVSHAPE        p4       p5
//                  amp      pch

// transfer func2: h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 h16
i 3 55 3 2000 5.06
i 3 58 3 5000 6.06
i 3 62 3 5000 4.06

f 0 1

e
</CsScore>
</CsoundSynthesizer>
