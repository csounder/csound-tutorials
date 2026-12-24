<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-nuclear-modern.csd: Nuclear Energy, Our Misunderstood Friend
// Jacob Joaquin. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 21, 1)
Tab20@global:i = ftgen(20, 0, 16, -2, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5, .5)
Tab21@global:i = ftgen(21, 0, 16, -2, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0)
Tab22@global:i = ftgen(22, 0, 16, -2, .5, .6, .4, .7, .3, .8, .2, .9, .1, .8, .2, .7, .3, .6, .4, .5)
Tab23@global:i = ftgen(23, 0, 16, -2, 0, .25, .5, .75, 1, .75, .5, .25, 0, .25, .5, .75, 1, .75, .5, .25)
Tab50@global:i = ftgen(50, 0, 256, 7, 1, 256, 1)
Tab51@global:i = ftgen(51, 0, 256, 7, 0, 128, 1, 128, 0)
Tab52@global:i = ftgen(52, 0, 256, 7, 0, 256, 1)
Tab53@global:i = ftgen(53, 0, 256, 7, 1, 200, 1, 56, 0)
Tab54@global:i = ftgen(54, 0, 256, 7, 0, 16, 1, 240, 0)
Tab55@global:i = ftgen(55, 0, 256, 7, 0, 10, 1, 190, 1, 56, 0)
Tab56@global:i = ftgen(56, 0, 256, 5, .01, 10, 1, 246, .01)
Tab80@global:i = ftgen(80, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab81@global:i = ftgen(81, 0, 16, -2, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 1, 2, 1)
Tab82@global:i = ftgen(82, 0, 16, -2, 2, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 1, 2, 2, 2)
Tab83@global:i = ftgen(83, 0, 16, -2, 2, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 2, 1)
Tab84@global:i = ftgen(84, 0, 16, -2, 2, 1, 2, 1, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 1)
Tab85@global:i = ftgen(85, 0, 16, -2, 1, 2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1)
Tab86@global:i = ftgen(86, 0, 16, -2, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 1, 2, 1, 2)
Tab100@global:i = ftgen(100, 0, 16, -2, 12, 0, 13, 12, 0, 10, 0, 4, 5, 0, 10, 4, 0, 0, -2, 10)
Tab101@global:i = ftgen(101, 0, 16, -2, 12, 0, 10, 12, 0, 13, 0, 5, 4, 0, 4, 10, 0, 0, -2, 13)
Tab102@global:i = ftgen(102, 0, 16, -2, 12, 0, 13, 10, 0, 12, 0, 10, 5, 0, 4, 5, 0, 0, -2, 0)
Tab103@global:i = ftgen(103, 0, 16, -2, 12, 0, 10, -2, 0, 4, 0, 10, 5, 0, 4, 19, 0, 0, 10, 13)

// nuclear energy - our "misunderstood" friend     (may 6, 1998)
// composed by  jacob joaquin
// e-mail

gdrum@global:i = 0.4
g100@global:a init 0
g101@global:a init 0
g102@global:a init 0
g103@global:a init 0
instr 1999  // the end
  event_i "e", 0, 36
endin

instr 1
  dur:i = p3
  pch:i = p4
  amp:i = p5
  ifn:i = p6
  pat:i = p7
  acc:i = p8
  env:i = p9
  filter:i = p10
  ipan:i = p11
  wet:i = p12

  it:i = 16 / dur

  kosc:k = oscil1(0, 1, dur, pat)
  kosc = cpspch((pch - 2) + 0.24 + (kosc * 0.01))

  kosc2:k = oscil1(0, 1, dur, acc)
  kosc2 = amp * (kosc2)

  kosc3:k = oscil:k(1, it, env)

  aosc:a = oscil:a(kosc2, kosc, ifn, -1)
  aosc2:a = oscil:a(kosc2, kosc * 0.004, ifn, -1)
  aosc3:a = oscil:a(kosc2, kosc * 0.996, ifn, -1)

  sig:a = (aosc + aosc2 + aosc3) * 0.333 * kosc3

  osc5:k = oscil:k(0.9, it, filter)
  osc5 = osc5 + 0.1

  sig = butterlp(sig * osc5, 5000)

  nin:k = oscil1(0, 1, dur, ipan)
  left:a = sig * (sqrt(1 - nin))
  right:a = sig * (sqrt(nin))
  outs left / 32768, right / 32768
  g100 = (g100 + sig) * wet
endin

instr 2
  dur:i = p3
  pch:i = cpspch(p4)
  amp:i = p5
  ipan:i = p6

  env:k = linseg:k(1, 0.01, amp, dur - 0.01, 1)
  osc:a = oscil:a(env, 440, 4)

  env = expon:k(2, dur, 0.01)
  osc2:a = butterbp(osc, pch, pch * env)
  osc2 = butterbp(osc2, pch, pch * env)

  osc = balance(osc2, osc)
  osc = osc * 0.5

  left:a = osc * (sqrt(1 - ipan))
  right:a = osc * (sqrt(ipan))
  outs left / 32768, right / 32768
  g101 = g101 + osc
endin

instr 3
  dur:i = p3
  pch:i = cpspch(p4)
  amp:i = p5
  ipan:i = p6

  env:k = linseg:k(0, 0.01, amp, dur - 0.02, amp * 0.5, 0.01, 0)

  env2:k = expon:k(19, dur, 1)
  env2 = env2 - 1

  afm:a = foscil(env, pch, 1, 0.5, env2, 1)

  left:a = afm * (sqrt(1 - ipan))
  right:a = afm * (sqrt(ipan))
  outs left / 32768, right / 32768
  g102 = g102 + afm
endin

instr 4
  dur:i = p3
  pch:i = cpspch(p4)
  pch2:i = cpspch(p5)
  amp:i = p6
  amp2:i = p7
  res:i = p8

  ifn:i = 4

  env2:k = expon:k(pch, dur, pch2)
  env3:k = line:k(amp, dur, amp2)

  osc:a = oscil:a(env3, 440, ifn)
  abp:a = butterbp(osc, env2, env2 * res)
  abp = butterbp(abp, env2, env2 * res)

  osc = balance(abp, osc)

  env:k = linseg:k(0, dur * 0.125, 1, dur * 0.875, 0)
  osc = osc * env

  outs osc / 32768, osc / 32768
endin

instr 5
  dur:i = p3
  pch:i = cpspch(p4)
  pch2:i = cpspch(p5)
  amp:i = p6 + 1
  amp2:i = p7 + 1
  iport:i = p8

  env:k = expseg:k(pch2, iport, pch, dur - iport, pch)
  env2:k = expseg:k(amp, dur * 0.25, amp2, dur * 0.75, amp2)
  env2 = env2 - 1

  osc:k = oscil:k(0.5, 6, 1, -1)
  osc = osc + 0.5

  afm:a = foscili(env2, env, 1, 0.5, 2 + osc, 1, -1)
  fm2:a = foscili(env2, env * 0.004, 1, 0.5, 2 + osc, 1, -1)
  fm3:a = foscili(env2, env * 0.996, 1, 0.5, 2 + osc, 1, -1)

  mix:a = (afm + fm2 + fm3) * 0.333
  g103 = g103 + mix
endin

instr 6
  snd:i = p4
  lvl:i = p5

  sig:a = soundin(snd)
  sig = sig * 32768
  sig = sig * lvl * gdrum
  outs sig / 32768, sig / 32768
endin

instr 100
  dur:i = p3
  wet:i = p4
  decay1:i = p5
  decay2:i = p6

  sig:a = g100 * wet

  left:a = reverb2(sig, decay1, 0.5)
  right:a = reverb(sig, decay2)

  outs left / 32768, right / 32768
  g100 = 0
endin

instr 101
  dur:i = p3
  wet:i = p4
  decay1:i = p5
  decay2:i = p6
  idelay:i = p7

  sig:a = g101 * wet

  left:a = reverb2(sig, decay1, 0.5)
  right:a = reverb(sig, decay2)

  right = delay(right, idelay)

  outs left / 32768, right / 32768
  g101 = 0
endin

instr 102
  dur:i = p3
  wet:i = p4
  decay:i = p5
  decay2:i = p6
  idelay:i = p7
  delay2:i = p8

  sig:a = g102 * wet

  left:a = reverb(sig, decay)
  right:a = reverb2(sig, decay2, 0.5)

  left = delay(left, idelay)
  right = delay(right, delay2)

  outs left / 32768, right / 32768
  g102 = 0
endin

instr 103
  sig:a = g103
  sig2:a = delay(sig, 0.05)

  outs sig / 32768, sig2 / 32768
  g103 = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
// Nuclear energy - our "misunderstood" friend (may 6, 1998)

//     COMPOSED BY  JACOB JOAQUIN

// e-mail

// Pan

// ENVELOPES

// ACCENT TABLES

// PATTERN TABLES

t 0 90

i 100 0 30 .05 1.5 1.7

i 101 0 30 .2 2.1 2 .25

i 102 0 30 .3 2 2.2 .15 .175

i 103 0 30

Dur Root Amp Shape Pat Acc Env Filter Pan Wet

// 1   2    3    4    5    6    7    8    9    10   11   12

i 1 0 4 6.04 15000 2 100 81 50 56 20 1

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 . 2 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 10000 2 100 . . 55 22 .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 . 2 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 5.04 . . 100 . . . . .

i 1 + . . . . 101 . . . . .

i 1 + . 6.04 15000 2 102 . . 56 20 .

i 2 32 1 9.00 8000 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 + . 9.00 . 0

i 2 + . 10.00 . 1

i 2 56 1 9.00 . 0

i 2 + . 10.00 . 1

i 2 60 1 9.00 . 0

i 2 + . 10.00 . 1

i 2 64 8 9.00 5000 .8

i 3 16 4 6.04 4000 .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 3 + 2 6.09 . .5

i 3 + 2 6.02 . .5

i 3 + 4 7.04 . .5

i 3 + 2 7.09 . .5

i 3 + 2 7.02 . .5

i 3 + 4 6.04 . .5

i 5 16 .5 9.16 9.12 5000 5000 .02

i 5 + .25 9.17 pp4 pp7 . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.14 . . . .

i 5 + .25 9.08 . . . .

i 5 + .5 9.09 . . . .

i 5 + .25 9.14 . . . .

i 5 + .75 9.08 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.17 . . . .

i 5 + .25 9.09 . . . .

i 5 + .75 9.08 . . . .

i 5 + .75 9.14 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.17 . . . .

i 5 24 .5 9.16 9.12 5000 5000 .01

i 5 + .25 9.17 pp4 pp7 . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.14 . . . .

i 5 + .25 9.08 . . . .

i 5 + .5 9.09 . . . .

i 5 + .25 9.14 . . . .

i 5 + .75 9.08 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .25 9.14 . . . .

i 5 + .5 9.16 . . . .

i 5 + .5 9.17 . . . .

i 5 + .25 9.09 . . . .

i 5 + .75 9.08 . . . .

i 5 + .75 9.14 . . . .

i 5 + .25 9.02 . . . .

i 5 + .25 9.17 . . . .

i 5 64 4 9.04 9.04 0 5000 .1

i 6 32 1 1 1  // Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 33 2 2 1.2  // Snare

i 6 + . . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 32.5 1 3 1.3  // Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 32 1 4 .8  // Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 40 1 1 1  // Kick

i 6 + .75 . .

i 6 + .25 . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 + 1 . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 41 2 2 1.2  // Snare

i 6 + .5 . .

i 6 + 1.5 . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 40.5 1 3 1.3  // Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 40 1 4 .8  // Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 48 1 1 1  // Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 49 2 2 1.2  // Snare

i 6 + . . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 48.5 1 3 1.3  // Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 48 1 4 .8  // Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 56 1 1 1  // Kick

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 57 2 2 1.2  // Snare

i 6 + .5 . .

i 6 + 1.5 . .

i 6 + . . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 56.5 1 3 1.3  // Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 56 1 4 .8  // Closed Hi-Hat

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 + . . .

i 6 64 1 1 1  // Kick

i 6 + .75 . .

i 6 + .25 . .

i 6 + .5 . .

i 6 + .25 . .

i 6 + 1.25 . .

i 6 65 2 2 1.2  // Snare

i 6 64.5 1 3 1.3  // Open Hi-hat

i 6 + . . .

i 6 + . . .

i 6 64 1 4 .8  // Closed Hi-Hat

i 6 + . . .

i 6 + . . .
</CsScore>
</CsoundSynthesizer>
