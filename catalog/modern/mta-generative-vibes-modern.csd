<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-generative-vibes-modern.csd: mta-generative-vibes
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 1, "marmstk1.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 128, 10, 1)

seed 0

grev1@global:a init 0
grev2@global:a init 0
gtime@global:k init 0

alwayson 99    // reverb

instr 1        // make chord

  amp:i = p4
  ifm:i = p5
  time:i = p6  // phasor time
  freq1:i = p7
  freq2:i = p8
  int1:i = p9
  int2:i = p10
  nnotes:i = p11 // number of notes in chord

  kfm:k = randomi:k(ifm, ifm * 1.05, 1)
  km:k = metro(kfm)
  dur:k = 1 / kfm

  freq:a = phasor:a(1 / time)
  gfreq@global:k = downsamp((freq1 + freq * (freq2 - freq1)))
  printks "\n freq: %.2f", 1, gfreq

  // ;                   p1  p2  p3  p4    p5     p6      p7
  schedkwhen km, 0, 0, 10, 0, kfm, amp, int1, int2, nnotes

endin

instr 10       // vibes

  ndx:i = 0
  ncr:i = 1
  imax:i = p7 - 1
  amp:i = db(p4)

  freq:i = i(gfreq)

loopit:

  iint:i = round(random(p5, p6))
  iint = (ndx > 0 ? iint : 0)
  ffactor:i = 2^((iint) / 12)

  freq = freq * ffactor
  amp = random:i(amp, amp * 1.05)
  schedule 11, 0, p3, amp, freq, ffactor, iint
  // ;print ifreq, iffactor, indx
  loop_le ndx, ncr, imax, loopit

  prints "\n "

endin

instr 11

  amp:i = p4
  freq:i = p5
  factor:i = p6
  iint:i = p7
  freq = freq * factor
  hrd:i = random:i(0.1, 0.9)
  pos:i = random:i(0.0, 1)
  imp:i = 1
  vibf:k = 6.0
  vamp:k = 0.05
  vibfn:i = 2
  dec:i = 0.1

  res:a = vibes(amp, freq, hrd, pos, imp, vibf, vamp, vibfn, dec)

  if nchnls == 2 then
  rpan:i = random:i(0, 1)
  out1:a, out2:a pan2 res, rpan

  ch2:i = (nchnls == 2 ? 2 : 3)
  outch 1, out1
  outch ch2, out2
  else

  rpan = random:i(1, nchnls)

  chn:i = round(rpan)
  outch chn, res

  endif

  // ;send to reverb
  rsend:i = random:i(0.2, 0.4)
  grev1 += rsend * out1
  grev2 += rsend * out2

  prints " %.2f: %.2f int: %.2f", gtime, freq, iint

endin

instr 99       // reverb
  gtime = timeinsts()
  rev1:a, rev2:a reverbsc grev1, grev2, 0.85, sr / 2
  ch1:i = (nchnls == 2 ? 1 : 7)
  ch2:i = (nchnls == 2 ? 2 : 8)
  outch ch1, rev1
  outch ch2, rev2
  clear grev1, grev2
endin

instr 1999     // the end
  event_i "e", 0, 0
endin
</CsInstruments>
<CsScore>
i 1999 40 1
// Table #1, the "marmstk1.wav" audio file.
// Table #2, a sine wave for the vibrato.
//         amp[dB]  metro[Hz] phasor[s]  freq1 freq2  int1 int2 nnotes
i 1 0  20 -15 5 1  110 110 5 5 4
i 1 +  10 -15 . 1  55  220 4 5 6
i 1 30 10 -15 . 10 220 220 4 4 2
i 1 +  10 -15 . 10 220 220 3 5 3
i 1 +  20 -18 . 20 220 55  2 8 7
i 1 +  10 -12 2 10 55  55  3 5 3
i 1 71 30 -9  6 30 330 330 2 3 2
i 1 +  10 -18 6 10 330 330 1 4 5
i 1 +  9  -18 2 10 30  20  4 8 6

e
</CsScore>
</CsoundSynthesizer>
