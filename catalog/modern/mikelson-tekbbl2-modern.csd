<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tekbbl2-modern.csd: Drum Machine with Filter Sweep
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 1025, 7, 1, 1025, 1)  // 1?
Tab3@global:i = ftgen(3, 0, 1025, -7, 8, 1025, 8)  // SPEED
Tab4@global:i = ftgen(4, 0, 1025, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909)  // SQUARE ?
Tab90@global:i = ftgen(90, 0, 1025, -7, 0, 1025, 1)  // RAMP, FADEIN, PANRL
Tab91@global:i = ftgen(91, 0, 1025, -7, 1, 1025, 0)  // SAW, FADEOUT, PANLR
Tab92@global:i = ftgen(92, 0, 1025, -7, 1, 1025, 1)  // CONST 1, PANL
Tab93@global:i = ftgen(93, 0, 1025, -7, .5, 1025, .5)  // CONST .5, PANC
Tab94@global:i = ftgen(94, 0, 1025, -7, 0, 1025, 0)  // CONST 0, PANR
Tab95@global:i = ftgen(95, 0, 1025, -7, .8, 513, .2, 512, .8)  // PANRLR
Tab96@global:i = ftgen(96, 0, 1025, -7, .2, 513, .8, 512, .2)  // PANLRL
Tab97@global:i = ftgen(97, 0, 1025, -7, 1, 1025, .7)  // FADEDOWN
Tab98@global:i = ftgen(98, 0, 1025, -7, .5, 1025, 1)  // FADEUP
Tab99@global:i = ftgen(99, 0, 1025, -7, 0, 513, 1, 512, 1)  // FADEIN & HOLD
Tab11@global:i = ftgen(11, 0, 1025, -7, .4, 256, 3, 513, 6.2)  // ACCENT ENVELOPE
Tab26@global:i = ftgen(26, 0, 16, -2, 1, 1, 1, 1, 1, 1, 1, 1)  // DURATION
Tab27@global:i = ftgen(27, 0, 16, -2, 0, 0, 0, 0, 0, 0, 0, 0)  // DRUM
Tab28@global:i = ftgen(28, 0, 16, -2, 4, 3.5, 2.5, 3, 2.8, 1.6, 4, 3.5)  // ACCENT
Tab29@global:i = ftgen(29, 0, 16, -2, 2, 1.8, 1.5, 1.4, 1.2, 1.0, 0, 0)  // AMP
Tab30@global:i = ftgen(30, 0, 16, -2, 0, 1.0, 1.2, 1.4, 1.5, 1.8, 2, 2)  // AMP
Tab10@global:i = ftgen(10, 0, 1025, -7, .4, 256, 3, 256, .2, 513, 6.2)  // ACCENT ENVELOPE
Tab21@global:i = ftgen(21, 0, 16, -2, 1, 1, 1, 1, 2, 1, 2, 1, 2, 2, 2)  // DURATION
Tab22@global:i = ftgen(22, 0, 16, -2, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5)  // DRUM
Tab23@global:i = ftgen(23, 0, 16, -2, 4, 3.5, 2.5, 3, 2.8, 1.6, 4, 3.5, 2.5, 3, 3)  // ACCENT
Tab24@global:i = ftgen(24, 0, 16, -2, 1.3, 0, 1.2, 1.1, 1, 0, 0, 0, 0, 0, 0)  // AMP
Tab25@global:i = ftgen(25, 0, 16, -2, 1.3, 0, .5, 1.1, 1, 0, 0, 0, 0, 0, 0)  // AMP

zakinit 50, 50
greverb@global:a init 0

// envelope
instr 5

  dur:i = p3
  amp:i = p4
  rate:i = p5
  tab1:i = p6
  ioutch:i = p7

  env1:k = oscili:k(amp, rate / dur, tab1)
  zkw env1, ioutch
endin

// drum machine
instr 30

  idur:i = p3
  iamp:i = p4
  durtab:i = p5
  drumtb:i = p6
  acctab:i = p7
  amptab:i = p8
  ispeed:i = p9
  steps:i = p10
  kinch:i = p11
  ioutch:i = p12

  step:k init steps - 1
  kspeed:k = oscili:k(1, 1 / p3, ispeed)

loop1:
  // read table values.
  kdur:k = table:k(frac((step + 1) / steps) * steps, durtab)
  drnum:k = table:k(step, drumtb)
  accnt:k = table:k(step, acctab)
  kamp:k = table:k(step, amptab)
  accnt1:k = table:k(frac((step + 1) / steps) * steps, acctab)
  dur1:k = kdur / kspeed                                  // make the step smaller.
  dclick:k = linseg:k(0, 0.002, 1, i(dur1) - 0.004, 1, 0.002, 0)
  accin:k = zkr(kinch)
  accnt = accnt * accin
  accnt1 = accnt1 * accin

  // switch between the different drums
  if (drnum != 0) kgoto next1
  // noise blip
  ampenv0:k = linseg:k(0, 0.01 / (i(accnt1) + 0.001), iamp / 2, 0.04 / (i(accnt1) + 0.001), 0, 0.01, 0)
  sig0:a = rand:a(ampenv0)
  flt1:a = butterlp(sig0, 400 * accnt)
  flt2:a = butterbp(sig0, 2000 * accnt, 400 * accnt)
  aout:a = flt1 * 4 + flt2 * 2
  kgoto endswitch
next1:
  if (drnum != 1) kgoto next2
  // dumb drum
  ampenv1:k = expseg:k(0.0001, 0.01 / (i(accnt1) + 0.001), iamp, 0.08 / (i(accnt1) + 0.001), 0.01)
  rnd1:a = rand:a(ampenv1)
  filt:a = reson(rnd1, 500 * accnt, 50 * accnt)
  aout = balance(filt, rnd1)
  kgoto endswitch
next2:
  if (drnum != 2) kgoto next3
  // dumb bass drum
  ampenv2:k = linseg:k(0, 0.02, iamp * 2, 0.5 / (i(accnt1) + 0.001), 0)
  freqenv:k = expseg:k(50, 0.05, 200 * i(accnt1) + 0.001, 0.8, 10)
  rnd2:a = rand:a(ampenv2)
  filt1:a = butterbp(rnd2, freqenv, freqenv / 32)
  osc1:a = oscil:a(ampenv2, freqenv, 1)
  // afilt2     butterbp       arnd2, kfreqenv*1.5, kfreqenv/32*1.5
  // aosc2      oscil          kampenv2, kfreqenv*1.5, 1
  aout = balance(filt + osc1, rnd2 * 0.5)
  kgoto endswitch
next3:
  if (drnum != 3) kgoto next4
  // ks snare
  ampenv3:k = linseg:k(0, 0.002, 1, i(dur1) - 0.022, 1, 0.02, 0)
  ptchenv:k = linseg:k(100, 0.01, 300, 0.2, 200, 0.01, 200)
  plk3:a = pluck(iamp / 2, ptchenv, 50, 2, 4, 1 / (1 + i(accnt)), 3)
  aout = plk3 * ampenv3
  kgoto endswitch

next4:
  if (drnum != 4) kgoto next5
  // FM Boink
  amp40:k = linseg:k(0, 0.002, 1, i(dur1) - 0.004, 1, 0.002, 0)
  amp41:k = linseg:k(0, 0.005, iamp, i(dur1) - 0.03, iamp * 0.1, 0.025, 0)
  amp42:k = linseg:k(0, 0.005, 1, i(dur1) - 0.01, 0, 0.005, 0)
  amp4:k = amp40 * amp41
  klfo:k = oscil:k(1, 8, 1)
  aout = foscil(amp4, 110 * accnt, 1, 1.5 + klfo, amp42 * accnt, 1)
  kgoto endswitch

next5:
  if (drnum != 5) kgoto next6
  // sorta cool knock sweep drum
  freqenv51:k = expseg:k(800 * i(accnt1) + 0.001, 0.04, 40, 0.01, 40)
  freqenv52:k = expseg:k(2000 * i(accnt1) + 0.001, 0.04, 150, 0.01, 150)
  ampenv5:k = linseg:k(0, 0.001, iamp, 0.1, iamp * 0.5, 0.05, 0, 0.01, 0)
  sig:a = rand:a(ampenv5)
  filt1 = reson(sig, freqenv51, freqenv51 / 32)
  filt2:a = reson(sig, freqenv52, freqenv52 / 16)
  out1:a = balance(filt1, sig)
  out2:a = balance(filt2, sig)
  aout = (out1 + out2) / 2
  kgoto endswitch

next6:
  if (drnum != 6) kgoto next7
  // ring mod drum 1
  ampenv6:k = linseg:k(0, 0.01 / (i(accnt1) + 0.001), iamp, 0.04 / (i(accnt1) + 0.001), 0, 0.001, 0)
  pchenv6:k = linseg:k(100, 0.01 / (i(accnt1) + 0.001), 400 * i(accnt1), 0.04 / (i(accnt1) + 0.001), 100, 0.001, 100)
  sig1:a = oscil:a(ampenv6, pchenv6, 1)
  sig2:a = oscil:a(ampenv6, pchenv6 * accnt, 1)
  aout = balance(sig1 * sig2, sig1)
  kgoto endswitch

next7:
  if (drnum != 7) kgoto next8
  // thunder bomb
  op4:a init 0
  ae70:k = linseg:k(0, 0.002, iamp, i(dur1) - 0.004, iamp, 0.002, 0)
  ae71:k = linseg:k(0, 0.1 * i(accnt1), 1, 0.2 * i(dur1) - 0.1 * i(accnt1), 0.8, 0.8 * i(dur1), 0)
  ae72:k = linseg:k(0, 0.1 * i(accnt1), 1, 0.2 * i(dur1) - 0.1 * i(accnt1), 0.8, 0.8 * i(dur1), 0)
  ae73:k = linseg:k(0, 0.1 * i(accnt1), 1, 0.2 * i(dur1) - 0.1 * i(accnt1), 0.8, 0.8 * i(dur1), 0)
  ae74:k = linseg:k(0, 0.1 * i(accnt1), 1, 0.2 * i(dur1) - 0.1 * i(accnt1), 0.8, 0.8 * i(dur1), 0)
  rnfqc:k = randh:k(165 * accnt1, 200)

  op4 = oscil:a(10 * ae74, 3 * (1 + 0.8 * op4) * rnfqc, 1)
  op3:a = oscil:a(20 * ae73, 0.5 * (1 + op4) * rnfqc, 1)
  op2:a = oscil:a(16 * ae72, 5.19 * rnfqc, 1)
  op1:a = oscil:a(2 * ae71, 0.5 * (1 + op2 + op3) * rnfqc, 1)
  aout = tone(op1 * ae70, 200 * accnt1)

next8:
  if (drnum != 8) kgoto endswitch
  // sorta cool knock sweep drum 2
  freqenv81:k = expseg:k(220 * i(accnt1) + 0.001, 0.25 / (i(accnt1) + 0.001), 40, 0.01, 40)
  ampenv8:k = expseg:k(0.01, 0.001 / (i(accnt1) + 0.001), iamp, 0.002, iamp * 0.5, 0.06, iamp, 0.05, iamp * 0.5, 0.1, 0.3 * iamp, 0.1, 0.05 * iamp, 0.01, 0.05 * iamp)
  dclick8:k = linseg:k(0, 0.002, 1, i(dur1) - 0.04, 1, 0.002, 0)
  sig = rand:a(ampenv8)
  flt:a = reson(sig, freqenv81, 1)
  bal:a = balance(flt, sig)
  aout = bal * dclick8
  kgoto endswitch

endswitch:
  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / steps) * steps
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch                        // , aout*kdclick*kamp

endin

// computer controlled metal acid bass
instr 40

  idur:i = p3
  iamp:i = p4
  durtab:i = p5
  pchtb:i = p6
  acctab:i = p7
  amptab:i = p8
  ispeed:i = p9
  steps:i = p10
  fcoch:i = p11
  rezch:i = p12
  ioutch:i = p13
  distab:i = p14
  pwmrate:i = 1
  band:i = 0
  pwmdc1:a init 0
  pwmdc2:a init 0
  pwmdc3:a init 0

  step:k init steps - 1
  kspeed:k = oscili:k(1, 1 / p3, ispeed)

loop1:
  // read table values.
  kdur:k = table:k(frac((step + 1) / steps) * steps, durtab)
  pch1:k = table:k(step, pchtb)
  accnt:k = table:k(step, acctab)
  amp1:k = table:k(step, amptab)
  amp2:k = table:k(frac((step + 1) / steps) * steps, amptab)
  accnt1:k = table:k(frac((step + 1) / steps) * steps, acctab)
  dur1:k = kdur / kspeed                                  // make the step smaller.
  dclick:k = linseg:k(0, 0.002, iamp, i(dur1) - 0.004, iamp, 0.002, 0)

  // play the current note
  kamp:k = linseg:k(0, 0.004, i(amp2), i(dur1) - 0.024, i(amp2) * 0.5, 0.02, 0)
  fqc:k = cpspch(pch1)

  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)

  fcoo:k = linseg:k(0.3, 0.04, 1, 0.1, 0.6, i(dur1) - 0.14, 0.3)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  krez:k = rezenv * acct2
  fqcadj:i = 0.149659863 * sr
  lfo1:k = oscili:k(0.1, pwmrate, 1)
  lfo2:k = oscili:k(0.1, pwmrate * 1.1, 1, 0.21)
  lfo3:k = oscili:k(0.1, pwmrate * 0.9, 1, 0.43)

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)                // Avoid aliasing
  pulse3:a = buzz(1, fqc, sr / 2 / fqc, 1)
  pulse2:a = vdelay(pulse3, 1000 / fqc / (lfo1 + 1) / 2, 1000 / 22)
  vpw1:a = pulse1 - pulse2                                // two inverted pulses at variable distance
  pwmdc1 = integ:a(vpw1)

  pulse4:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)        // avoid aliasing
  pulse6:a = buzz(1, fqc * 0.995, sr / 2 / fqc, 1)
  pulse5:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.995, 1000 / 22)
  vpw2:a = delay(pulse4 - pulse5, 0.05)                   // two inverted pulses at variable distance
  pwmdc2 = integ:a(vpw2)

  pulse7:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)        // avoid aliasing
  pulse9:a = buzz(1, fqc * 0.997, sr / 2 / fqc, 1)
  pulse8:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2 * 0.997, 1000 / 22)
  vpw3:a = delay(pulse7 - pulse8, 0.02)                   // two inverted pulses at variable distance
  pwmdc3 = integ:a(vpw3)

  axn:a = pwmdc1 + pwmdc2 + pwmdc3

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = krez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  arez:a = (yn2 - yn2l) * 0.5
  aclip:a = tablei:a(arez, distab, 1, 0.5)
  aout:a = aclip * 0.5 + yn2l

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / steps) * steps
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch

endin

// warbly synth with fifths filter
instr 41

  idur:i = p3
  iamp:i = p4
  durtab:i = p5
  pchtb:i = p6
  acctab:i = p7
  amptab:i = p8
  ispeed:i = p9
  steps:i = p10
  fcoch:i = p11
  rezch:i = p12
  ioutch:i = p13
  distab:i = p14
  pwmrate:i = 1
  band:i = 0

  step:k init steps - 1
  kspeed:k = oscili:k(1, 1 / p3, ispeed)

loop1:
  // read table values.
  kdur:k = table:k(frac((step + 1) / steps) * steps, durtab)
  pch1:k = table:k(step, pchtb)
  accnt:k = table:k(step, acctab)
  amp1:k = table:k(step, amptab)
  amp2:k = table:k(frac((step + 1) / steps) * steps, amptab)
  accnt1:k = table:k(frac((step + 1) / steps) * steps, acctab)
  dur1:k = kdur / kspeed                                  // make the step smaller.
  dclick:k = linseg:k(0, 0.002, iamp, i(dur1) - 0.004, iamp, 0.002, 0)

  // play the current note
  kamp:k = linseg:k(0, 0.004, i(amp2), i(dur1) - 0.024, i(amp2) * 0.5, 0.02, 0)
  fqc:k = cpspch(pch1)

  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)

  fcoo:k = linseg:k(0.3, 0.01, 1, 0.1, 0.6, i(dur1) - 0.14, 0.3)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  rez:k = rezenv * acct2
  fqcadj:i = 0.149659863 * sr
  lfo1:k = oscili:k(0.1, pwmrate, 1)
  lfo2:k = oscili:k(0.1, pwmrate * 1.1, 1, 0.21)
  rtramp:k = linseg:k(1, i(dur1), 8)
  lfo3:k = oscili:k(0.04, rtramp, 1, 0.21)

  pulse1:a = buzz(1, fqc / (lfo3 + 1), sr / 2 / fqc, 1)   // avoid aliasing
  pulse3:a = buzz(1, fqc / (lfo3 + 1), sr / 2 / fqc, 1)
  pulse2:a = vdelay(pulse3, 1000 / fqc / (lfo1 + 1) / 2, 1000 / 22)
  vpw1:a = pulse1 - pulse2                                // two inverted pulses at variable distance
  pwmdc1:a = integ:a(vpw1)

  pulse4:a = buzz(1, fqc * 1.5 / (lfo3 + 1), sr / 2 / fqc, 1) // avoid aliasing
  pulse6:a = buzz(1, fqc * 1.5 / (lfo3 + 1), sr / 2 / fqc, 1)
  pulse5:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2, 1000 / 22)
  vpw2:a = delay(pulse4 - pulse5, 0.05)                   // two inverted pulses at variable distance
  pwmdc2:a = integ:a(vpw2)

  axn:a = pwmdc1 + pwmdc2

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole) fifth
  kc5:k = fqcadj / fco / 1.5
  rez25:k = rez / (1 + exp(fco / 1.5 / 11000))
  a15:k = kc5 / rez2 - (1 + rez25 * band)
  asq5:k = kc5 * kc5
  kb5:k = 1 + a15 + asq5

  yn5:a = nlfilt(axn / kb5, (a15 + 2 * asq5) / kb5, -asq5 / kb5, 0, 0, 1)
  yn25:a = nlfilt(yn5 / kb5, (a15 + 2 * asq5) / kb5, -asq5 / kb5, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  aout:a = yn2 - yn2l + yn25

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / steps) * steps
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch

endin

// synth with FM filter resonance
instr 42

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  fcoch:i = p6
  rezch:i = p7
  bndtab:i = p8
  ioutch:i = p9
  fmfqc:i = p10
  fmamp:i = p11
  band:i = 0

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)

  // play the current note
  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)
  pbend:k = oscili:k(1, 1 / dur, bndtab)
  kfqc:k = ifqc * pbend

  lfo1:k = 1                                              // oscili 1, imodfqc, imodtab, .5
  fco:k = fcoenv * (lfo1 + 1.5) + 30
  rez:k = rezenv
  fqcadj:i = 0.149659863 * sr

  pulse1:a = buzz(1, kfqc, sr / 2 / kfqc, 1)              // avoid aliasing
  saw1:a = integ:a(pulse1)

  pulse2:a = buzz(1, kfqc * 0.505, sr / 2 / kfqc * 0.505, 1) // avoid aliasing
  saw2:a = integ:a(pulse2)

  axn:a = saw1 + saw2 - 1

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)
  // Amp   Fqc       Car  Mod     MAmp       Wave
  res2:a = foscil(krms, fco, 1, fmfqc, fmamp, 1)
  aout:a = butterhp(yn2l + res2 / 4, 20)

  zaw aout * kamp, ioutch

endin

// sequenced synth with FM resonance filter
instr 43

  idur:i = p3
  iamp:i = p4
  durtab:i = p5
  pchtb:i = p6
  acctab:i = p7
  amptab:i = p8
  ispeed:i = p9
  steps:i = p10
  fcoch:i = p11
  rezch:i = p12
  ioutch:i = p13
  band:i = 0

  step:k init steps - 1
  kspeed:k = oscili:k(1, 1 / p3, ispeed)

loop1:
  // read table values.
  kdur:k = table:k(frac((step + 1) / steps) * steps, durtab)
  pch1:k = table:k(step, pchtb)
  accnt:k = table:k(step, acctab)
  amp1:k = table:k(step, amptab)
  amp2:k = table:k(frac((step + 1) / steps) * steps, amptab)
  accnt1:k = table:k(frac((step + 1) / steps) * steps, acctab)
  dur1:k = kdur / kspeed                                  // make the step smaller.
  dclick:k = linseg:k(0, 0.002, iamp, i(dur1) - 0.004, iamp, 0.002, 0)

  // play the current note
  kamp:k = linseg:k(0, 0.004, i(amp2), i(dur1) - 0.024, i(amp2) * 0.5, 0.02, 0)
  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)
  fqc:k = cpspch(pch1)

  fcoo:k = linseg:k(0.6, 0.01, 1.5, 0.1, 1, i(dur1) - 0.14, 0.6)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  rez:k = rezenv
  fqcadj:i = 0.149659863 * sr

  pulse1:a = buzz(1, fqc, sr / 2 / fqc, 1)                // avoid aliasing
  saw1:a = integ:a(pulse1)

  pulse2:a = buzz(1, fqc * 0.505, sr / 2 / fqc * 0.505, 1) // avoid aliasing
  saw2:a = integ:a(pulse2)

  axn:a = saw1 + saw2 - 1

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)
  // Amp   Fqc       Car  Mod      MAmp  Wave
  res2:a = foscil(krms, fco, 1, accnt1, 2, 1)
  aout:a = yn2l + res2 / 4

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / steps) * steps
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch

endin

// synth with noise filter resonance
instr 44

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  fcoch:i = p6
  rezch:i = p7
  bndtab:i = p8
  ioutch:i = p9
  band:i = 0

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0)

  // play the current note
  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)
  pbend:k = oscili:k(1, 1 / dur, bndtab)
  kfqc:k = ifqc * pbend

  lfo1:k = 1                                              // oscili 1, imodfqc, imodtab, .5
  fco:k = fcoenv * (lfo1 + 1.5) + 30
  rez:k = rezenv
  fqcadj:i = 0.149659863 * sr

  pulse1:a = buzz(1, kfqc, sr / 2 / kfqc, 1)              // avoid aliasing
  saw1:a = integ:a(pulse1)

  pulse2:a = buzz(1, kfqc * 0.505, sr / 2 / kfqc * 0.505, 1) // avoid aliasing
  saw2:a = integ:a(pulse2)

  axn:a = saw1 + saw2 - 1

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)

  rand1:a = rand:a(krms)
  res2:a = butterbp(rand1, fco, fco / 8)
  res3:a = butterbp(rand1, fco * 1.5, fco / 32 * 1.5)
  aout:a = yn2l + (res2 + res3)

  zawm aout * kamp, ioutch

endin

// spherical lissajous oscillators
instr 45

  fqc:i = cpspch(p5)
  iu:i = p6
  iv:i = p7
  rt2:i = sqrt(2)
  radius:i = 1
  outx:i = p8
  outy:i = p9
  ioutz:i = p10

  ampenv:k = linseg:k(0, 0.01, p4, p3 - 0.03, p4 * 0.5, 0.02, 0)

  // cosines
  cosu:a = oscil:a(1, iu * fqc, 1, 0.25)
  cosv:a = oscil:a(1, iv * fqc, 1, 0.25)

  // sines
  sinu:a = oscil:a(1, iu * fqc, 1)
  sinv:a = oscil:a(1, iv * fqc, 1)

  // compute x and y
  ax:a = radius * sinu * cosv
  ay:a = radius * sinu * sinv
  az:a = radius * cosu

  zaw ampenv * ax, outx
  zaw ampenv * ay, outy
  zaw ampenv * az, ioutz

endin

// granular synthesis v. 2
instr 46

  dur:i = p3
  iamp:i = p4
  fqc:i = cpspch(p5)
  grtab:i = p6
  wintab:i = p7
  frngtab:i = p8
  dens:i = p9
  attk:i = p10
  decay:i = p11
  bndtab:i = p12
  gdur:i = 0.2

  kamp:k = linseg:k(0, attk, 1, dur - attk - decay, 1, decay, 0)
  bend:k = oscil:k(1, 1 / dur, bndtab)
  frng:k = oscil:k(1, 1 / dur, frngtab)

  // Amp  Fqc         Dense  AmpOff PitchOff    GrDur  GrTable   WinTable  MaxGrDur
  outl:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)
  outr:a = grain(p4, fqc * bend, dens, 100, fqc * frng, gdur, grtab, wintab, 5)

  outs outl * kamp, outr * kamp

endin

// warbly synth with fifths filter 2
instr 47

  idur:i = p3
  iamp:i = p4
  durtab:i = p5
  pchtb:i = p6
  acctab:i = p7
  amptab:i = p8
  ispeed:i = p9
  steps:i = p10
  fcoch:i = p11
  rezch:i = p12
  ioutch:i = p13
  distab:i = p14
  ivibr:i = p15
  pwmrate:i = 1
  band:i = 0

  step:k init steps - 1
  kspeed:k = oscili:k(1, 1 / p3, ispeed)

loop1:
  // read table values.
  kdur:k = table:k(frac((step + 1) / steps) * steps, durtab)
  pch1:k = table:k(step, pchtb)
  accnt:k = table:k(step, acctab)
  amp1:k = table:k(step, amptab)
  amp2:k = table:k(frac((step + 1) / steps) * steps, amptab)
  accnt1:k = table:k(frac((step + 1) / steps) * steps, acctab)
  dur1:k = kdur / kspeed                                  // make the step smaller.
  dclick:k = linseg:k(0, 0.002, iamp, i(dur1) - 0.004, iamp, 0.002, 0)

  // play the current note
  kamp:k = linseg:k(0, 0.004, i(amp2), i(dur1) - 0.024, i(amp2) * 0.5, 0.02, 0)
  fqc:k = cpspch(pch1)

  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)

  fcoo:k = linseg:k(0.3, 0.01, 1, 0.1, 0.6, i(dur1) - 0.14, 0.3)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  rez:k = rezenv * acct2
  fqcadj:i = 0.149659863 * sr
  lfo1:k = oscili:k(0.1, pwmrate, 1)
  lfo2:k = oscili:k(0.1, pwmrate * 1.1, 1, 0.21)
  rtramp:k = linseg:k(1, i(dur1), 8)
  lfo3:k = oscili:k(0.04 * ivibr, rtramp, 1, 0.21)

  pulse1:a = buzz(1, fqc / (lfo3 + 1), sr / 2 / fqc, 1)   // avoid aliasing
  pulse3:a = buzz(1, fqc / (lfo3 + 1), sr / 2 / fqc, 1)
  pulse2:a = vdelay(pulse3, 1000 / fqc / (lfo1 + 1) / 2, 1000 / 22)
  vpw1:a = pulse1 - pulse2                                // two inverted pulses at variable distance
  pwmdc1:a = integ:a(vpw1)

  pulse4:a = buzz(1, fqc * 1.5 / (lfo3 + 1), sr / 2 / fqc, 1) // avoid aliasing
  pulse6:a = buzz(1, fqc * 1.5 / (lfo3 + 1), sr / 2 / fqc, 1)
  pulse5:a = vdelay(pulse6, 1000 / fqc / (lfo2 + 1) / 2, 1000 / 22)
  vpw2:a = delay(pulse4 - pulse5, 0.05)                   // two inverted pulses at variable distance
  pwmdc2:a = integ:a(vpw2)

  axn:a = pwmdc1 + pwmdc2

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco
  rez2:k = rez / (1 + exp(fco / 11000))
  ka1:k = kc / rez2 - (1 + rez2 * band)
  asq:k = kc * kc
  kb:k = 1 + ka1 + asq

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1)

  // resonant lowpass filter (4 pole) fifth
  kc5:k = fqcadj / fco / 1.5
  rez25:k = rez / (1 + exp(fco / 1.5 / 11000))
  a15:k = kc5 / rez2 - (1 + rez25 * band)
  asq5:k = kc5 * kc5
  kb5:k = 1 + a15 + asq5

  yn5:a = nlfilt(axn / kb5, (a15 + 2 * asq5) / kb5, -asq5 / kb5, 0, 0, 1)
  yn25:a = nlfilt(yn5 / kb5, (a15 + 2 * asq5) / kb5, -asq5 / kb5, 0, 0, 1)

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  aout:a = yn2 - yn2l + yn25

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = frac((step + 1) / steps) * steps
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch

endin

// planar rotation in three dimensions
instr 50

  fqc:i = p4
  phase:i = p5
  plane:i = p6
  nxx:i = p7
  iny:i = p8
  nzz:i = p9
  outx:i = p10
  outy:i = p11
  ioutz:i = p12

  cost:k = oscil:k(1, fqc, 1, 0.25 + phase)
  sint:k = oscil:k(1, fqc, 1, phase)
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)

  ax:a = zar(nxx)
  ay:a = zar(iny)
  az:a = zar(nzz)

  // rotation in x-y plane
  if (plane != 1) goto next1
  axr:a = ax * cost + ay * sint
  ayr:a = -ax * sint + ay * cost
  azr:a = az
  goto next3

  // rotation in x-z plane
next1:
  if (plane != 2) goto next2
  axr = ax * cost + az * sint
  ayr = ay
  azr = -ax * sint + az * cost
  goto next3

  // rotation in y-z plane
next2:
  axr = ax
  ayr = ay * cost + az * sint
  azr = -ay * sint + az * cost

next3:
  zaw axr * amp, outx
  zaw ayr * amp, outy
  zaw azr * amp, ioutz

endin

// delay
instr 100

  dtime:i = p4
  fdback:i = p5
  iinch:i = p6
  ioutch:i = p7
  aout:a init 0

  ain:a = zar(iinch)
  aout = delay((aout + ain) * fdback, dtime)
  zaw aout + ain, ioutch
endin

// mixer section
instr 190

  dur:i = p3
  amp:i = p4
  chin:i = p5
  ipan:i = p6
  ifader:i = p7

  sig1:a = zar(chin)                                      // read input channel 1

  kfader:k = oscil:k(1, 1 / dur, ifader)
  panner:k = oscil:k(1, 1 / dur, ipan)

  gl1:k = kfader * sqrt(panner)                           // left gain
  gr1:k = kfader * sqrt(1 - panner)                       // right gain

  dclick:k = linseg:k(0, 0.002, amp, p3 - 0.004, amp, 0.002, 0) // declick

  sigl:a = sig1 * gl1                                     // scale and sum
  sigr:a = sig1 * gr1

  outs dclick * sigl, dclick * sigr                       // output stereo pair

endin

// medium room reverb with controls
instr 192

  dur:i = p3
  amp:i = p4
  inch1:i = p5
  inch2:i = p6
  inch3:i = p7
  inch4:i = p8
  inch5:i = p9
  inch6:i = p10
  decay:i = 2.0
  dense:i = 0.82
  dense2:i = 0.9
  preflt:i = 5000
  hpfqc:i = 4100
  lpfqc:i = 200

  del71:a init 0
  del11:a init 0
  del12:a init 0
  del13:a init 0
  del31:a init 0
  del61:a init 0
  del62:a init 0

  dclick:k = linseg:k(0, 0.002, amp, dur - 0.004, amp, 0.002, 0)

  // initialize
  in1:a = zar(inch1)
  in2:a = zar(inch2)
  in3:a = zar(inch3)
  in4:a = zar(inch4)
  in5:a = zar(inch5)
  in6:a = zar(inch6)

  sig0:a = in1 + in2 + in3 + in4 + in5 + in6

  flt01:a = butterlp(sig0, preflt)                        // pre-filter
  flt02:a = butterhp(0.4 * del71 * dense2, hpfqc)         // feed-back filter
  flt03:a = butterlp(0.4 * flt02, lpfqc)                  // feed-back filter
  sum01:a = flt01 + 0.5 * flt03                           // initial mix

  // double nested all-pass
  sum11:a = del12 - 0.35 * del11 * dense                  // first inner feedforward
  sum12:a = del13 - 0.45 * sum11 * dense                  // second inner feedforward
  out11:a = sum12 - 0.25 * sum01 * dense                  // outer feedforward
  del11 = delay(sum01 + 0.25 * out11 * dense, 0.0047 * decay) // outer feedback
  del12 = delay(del11 + 0.35 * sum11 * dense, 0.0083 * decay) // first inner feedback
  del13 = delay(sum11 + 0.45 * sum12 * dense, 0.0220 * decay) // second inner feedback

  del21:a = delay(out11, 0.005 * decay)                   // delay 1

  // all-pass 1
  sub31:a = del31 - 0.45 * del21 * dense                  // feedforward
  del31 = delay(del21 + 0.45 * sub31 * dense, 0.030 * decay) // feedback

  del41:a = delay(sub31, 0.067 * decay)                   // delay 2
  del51:a = delay(0.4 * del41, 0.015 * decay)             // delay 3
  out51:a = flt01 + del41

  // single nested all-pass
  sum61:a = del62 - 0.35 * del61 * dense                  // inner feedforward
  out61:a = sum61 - 0.25 * out51 * dense                  // outer feedforward
  del61 = delay(out51 + 0.25 * out61 * dense, 0.0292 * decay) // outer feedback
  del62 = delay(del61 + 0.35 * sum61 * dense, 0.0098 * decay) // inner feedback

  aout:a = 0.5 * out11 + 0.5 * del41 + 0.5 * out61        // combine outputs

  del71 = delay(out61, 0.108 * decay)                     // delay 4

  outs aout * dclick, -aout * dclick

endin

// ZAK clear
instr 195

  zacl 0, 50
  zkcl 0, 50

endin
</CsInstruments>
<CsScore>
// TEKNOBUBBLE
// This song is based around drum machine and sequencer based sounds.
// Coded: february-may 1998 by hans mikelson

t0 60

// DRUMS
// ENVELOPE
//  STA DUR AMP RATE TABLE OUTKCH
i 5 0   6   1   1    10    2
// Drums : 0=hihat, 1=tap, 2=bass, 3=ks snare, 4=fmboink, 5=sweep, 6=ringmod1
//   STA DUR AMP  DURTAB DRUMTAB ACCENT AMPTAB SPEED STEPS INKCH OUTCH
i 30 0   6   .244 26     27      28     29     3     8     2     3
i 30 0   6   .244 26     27      28     30     3     8     2     4
// MIXER
//    STA DUR AMP CH PAN FADER
i 190 0   6   1   3  92  92
i 190 0   6   1   4  94  92

// DRUMS
// ENVELOPE
//  STA DUR AMP RATE TABLE OUTKCH
i 5 0   6   1   1    10    1
// Drums : 0=hihat, 1=tap, 2=bass, 3=ks snare, 4=fmboink, 5=sweep, 6=ringmod1
//   STA DUR AMP  DURTAB DRUMTAB ACCENT AMPTAB SPEED STEPS INKCH OUTCH
i 30 0   6   .244 21     22      23     24     3     12    1     1
i 30 0   6   .244 21     22      23     25     3     12    1     2
// MIXER
//    STA DUR AMP CH PAN FADER
i 190 0   6   1   1  92  92
i 190 0   6   1   2  94  92

// CLEAR ZAK
//      STA  DUR
i 195 0 6
</CsScore>
</CsoundSynthesizer>
