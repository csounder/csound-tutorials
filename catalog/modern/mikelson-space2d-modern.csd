<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-space2d-modern.csd: Drum Machine Flying around Your Head
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab4@global:i = ftgen(4, 0, 1024, -7, 16000, 128, 12000, 384, 3000, 128, 8000, 256, 20000, 256, 16000)  // HRTF LEFT
Tab5@global:i = ftgen(5, 0, 1024, -7, 8000, 128, 3000, 384, 12000, 128, 16000, 256, 20000, 256, 8000)  // HRTF RIGHT
Tab2@global:i = ftgen(2, 0, 1025, 7, 1, 1025, 1)  // 1?
Tab3@global:i = ftgen(3, 0, 1025, -7, 10, 1025, 10)  // SPEED
Tab21@global:i = ftgen(21, 0, 32, -2, 1, 7, 1, 7, 1, 7, 2, 1, 5, 1, 7, 1, 7, 1, 6, 4, 1, 4, 6, 1, 7, 1, 7, 1)  // DURATION
Tab22@global:i = ftgen(22, 0, 32, -2, 8, 8, 8, 8, 8, 8, 8, 2, 8, 8, 8, 2, 2, 8, 8, 2, 2, 2, 8, 8, 8, 8, 8, 8)  // DRUM
Tab23@global:i = ftgen(23, 0, 32, -2, .68, .55, .52, .45, .65, .54, .46, .50, .51, .63, .54, .54, .68, .55, .52, .45, .65, .54, .46, .50, .51, .63, .54, .54)  // ACCENT
Tab24@global:i = ftgen(24, 0, 32, -2, 1.4, 0, .8, 0, 1.4, 0, .8, 1, 0, 1.4, 0, .8, 0, 1.4, 0, 1, 1, 0, 0, 0, 0, .6, .2, .8)  // AMP
Tab11@global:i = ftgen(11, 0, 1025, -7, 12, 129, 12, 128, 12, 256, 12, 256, 12, 128, 12, 128, 12)  // MOVING SOURCE Y

// spatial audio
// coded by hans mikelson october 1998
// this spatial audio system included the following features:
// 1. moving sound source with table supplied moving x and y coordinates
// 2. volume decreases as 1/r^2
// 3. filtering of sound due to air absorption
// 4. doppler effect due to moving sound
// 5. simplified hrtf for head shadow filtering
// 6. inter ear time delay
// 7. speaker cross-talk cancellation based on both inter ear time delay & head shadowing

zakinit 50, 50

// envelope
instr 2

  dur:i = p3
  amp:i = p4
  rate:i = p5
  tab1:i = p6
  ioutch:i = p7

  env1:k = oscili:k(amp, rate / dur, tab1)
  zkw env1, ioutch
endin

// blip
instr 3

  dur:i = p3
  iamp:i = p4
  ifqc:i = cpspch(p5)
  ioutch:i = p6

  aamp:a = linseg:a(0, dur / 2, 0.00305, dur / 2, 0)
  fbw:k = linseg:k(10, dur, 1000)
  kfqc:k = linseg:k(ifqc / 2, dur, ifqc * 2)
  sig:a = rand:a(iamp)
  aout:a = butterbp(sig, kfqc, ifqc / fbw)

  zawm aout * aamp, ioutch

endin

// drum machine
instr 4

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
  ampenv1:k = expseg:k(0.001, 0.02 / (i(accnt1) + 0.001), iamp, 0.02 * i(accnt1), 0.01)
  rnd1:a = rand:a(ampenv1)
  rvb1:a = reverb2(rnd1, i(dur1) * accnt1, 1 / (1 + accnt1))
  aout = butterhp(rvb1, 1000 / (accnt + 0.1))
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
  aout = balance(filt1 + osc1, rnd2 * 0.5)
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
  // FM boink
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
  if (drnum != 8) kgoto next9
  // kick drum
  freqenv81:k = expseg:k(220 * i(accnt1) + 0.001, 0.25 / (i(accnt1) + 0.001), 40, 0.01, 40)
  ampenv8:k = expseg:k(0.01, 0.001 / (i(accnt1) + 0.001), iamp, 0.2, iamp * 0.5, 0.1, 0.3 * iamp, 0.1, 0.05 * iamp, 0.01, 0.05 * iamp)
  dclick8:k = linseg:k(0, 0.002, 1, i(dur1) - 0.04, 1, 0.002, 0)
  sig = rand:a(ampenv8)
  flt:a = reson(sig, freqenv81, 1)
  bal:a = balance(flt, sig)
  krms:k = rms(bal, 1000)
  cmp1:k = (krms > 10000) ? 0.1 : 1
  kcmp:k = port(cmp1, 0.01)
  acmp:a = bal * kcmp
  aout = acmp * dclick8
  kgoto endswitch

  // noise drum
next9:
  if (drnum != 9) kgoto endswitch

  fqc9:i = 500
  iq9:i = i(accnt1)
  vol9:i = 0.1
  ton9:i = 10
  fqcl9:k = expseg:k(0.1 * fqc9, i(dur1), 2 * fqc9)       // low shelf frequency
  kq9:k = expseg:k(0.1 * fqc9, i(dur1), 2 * fqc9)         // EQ sweep quality
  fqch9:k = expseg:k(10 * fqc9, i(dur1), 0.5 * fqc9)      // high shelf frequency

  nz9:a = rand:a(0.5)                                     // white noise

  a19:a = pareq(nz9, fqcl9, vol9, iq9, 1)                 // low shelf sweep
  a29:a = pareq(nz9, fqc9, 1 / vol9, kq9, 0)              // EQ sweep
  a39:a = pareq(nz9, fqch9, vol9, iq9, 2)                 // high shelf sweep

  dclk9:a = expseg:a(iamp / 10 + 0.001, 0.002, iamp + 0.001, i(dur1) - 0.002, iamp / 100 + 0.001) // amplitude envelope

  aout = ((a29 - a39) + (a29 - a19) * ton9) * dclk9       // mix it up to sound nice

endswitch:
  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  // kstep     =              frac((kstep + 1)/isteps)*isteps
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch                        // , aout*kdclick*kamp

endin

// sequenced synth with FM resonance filter
instr 8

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

  // Amp, Fqc,       Wave, PWM, Sine, MaxDelay
  saw1:a = vco(1, fqc, 1, 0.5, 1, 1 / i(fqc))
  saw2:a = vco(1, fqc * 0.505, 1, 0.5, 1, 1 / i(fqc))
  saw3:a = vco(1, fqc * 1.01, 1, 0.5, 1, 1 / i(fqc))

  axn:a = saw1 + saw2

  // resonant lowpass filter (4 pole)
  ayn:a = rezzy(axn, fco, rez)
  yn2:a = rezzy(ayn, fco, rez)

  // resonant lowpass filter (4 pole)
  ynl:a = rezzy(axn, fco, 1)
  yn2l:a = rezzy(ynl, fco, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)
  // Amp   Fqc       Car  Mod               MAmp    Wave
  res2:a = foscil(krms, fco, 1, accnt1 + res1 / 4, 3.5, 1)
  aout:a = yn2l + res2 / 2

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  // printk    .1, kstep
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch
  // outs      aout*kdclick*kamp, aout*kdclick*kamp

endin

// sequenced synth with VCO resonance filter
instr 9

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
  kamp:k = linseg:k(0, 0.04, i(amp2), i(dur1) - 0.08, i(amp2) * 0.8, 0.04, 0)
  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)
  fqc:k = cpspch(pch1)

  fcoo:k = linseg:k(0.8, 0.1, 1.2, 0.1, 1, i(dur1) - 0.2, 0.8)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  rez:k = rezenv

  // Amp, Fqc,       Wave, PWM, Sine, MaxDelay
  saw1:a = vco(1, fqc, 1, 0.5, 1, 1 / i(fqc))
  saw2:a = vco(1, fqc * 0.505, 1, 0.5, 1, 1 / i(fqc))

  axn:a = saw1 + saw2

  // resonant lowpass filter (4 pole)
  ayn:a = rezzy(axn, fco, rez)
  yn2:a = rezzy(ayn, fco, rez)

  // resonant lowpass filter (4 pole)
  ynl:a = rezzy(axn, fco, 1)
  yn2l:a = rezzy(ynl, fco, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)

  // Amp,  Fqc,   Wave, PWM, Sine, MaxDelay
  res3:a = vco(krms, fco, 1, 0.5, 1, 0.1)
  res2:a = rezzy(res3, 4000, 10)
  aout:a = yn2l + res2 / 2

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  // printk    .1, kstep
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch
  // outs      aout*kdclick*kamp, aout*kdclick*kamp

endin

// sequenced synth with VCO resonance filter
instr 10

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

  // Amp, Fqc,       Wave, PWM, Sine, MaxDelay
  saw1:a = vco(1, fqc, 2, 0.5, 1, 1 / i(fqc))
  saw2:a = vco(1, fqc * 1.01, 2, 0.5, 1, 1 / i(fqc))

  axn:a = saw1 + saw2

  // resonant lowpass filter (4 pole)
  ayn:a = rezzy(axn, fco, rez)
  yn2:a = rezzy(ayn, fco, rez)

  // Resonant Lowpass Filter (4 Pole)
  ynl:a = rezzy(axn, fco, 1)
  yn2l:a = rezzy(ynl, fco, 1)

  res1:a = yn2 - yn2l
  krms:k = rms(res1, 100)

  // Amp,  Fqc,   Wave, PWM, Sine, MaxDelay
  res3:a = vco(krms, fco, 2, 0.5, 1, 0.1)
  res2:a = rezzy(res3, 5000, 20)
  aout:a = yn2l + res2

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  // printk    .1, kstep
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch
  // outs      aout*kdclick*kamp, aout*kdclick*kamp

endin

// bass synth pwm
instr 11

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
  pwm:k = oscili:k(0.2, 1, 71)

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
  kamp:k = linseg:k(0, 0.004, i(amp2), 0.02, i(amp2), i(dur1) - 0.044, i(amp2) * 0.5, 0.02, 0)
  fcoenv:k = zkr(fcoch)
  rezenv:k = zkr(rezch)
  fqc:k = cpspch(pch1)

  fcoo:k = linseg:k(0.6, 0.01, 1.5, 0.1, 1, i(dur1) - 0.14, 0.6)
  acct2:k = linseg:k(1 / i(accnt1), 0.04, i(accnt1), 0.1, 1 / i(accnt1), i(dur1) - 0.14, 1 / i(accnt1))
  fco:k = fcoo * fcoenv * acct2
  rez:k = rezenv

  // Amp, Fqc,       Wave, PWM, Sine, MaxDelay
  saw1:a = vco(1, fqc, 2, 0.7 + pwm, 1, 1 / i(fqc))

  axn:a = saw1

  // resonant lowpass filter (4 pole)
  ayn:a = rezzy(axn, fco, rez)
  aout:a = rezzy(ayn, fco, rez)

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  // printk    .1, kstep
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch
  // outs      aout*kdclick*kamp, aout*kdclick*kamp

endin

// sequenced synth with pluck
instr 12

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

  // Amp, Fqc,       Fqc  Wave Method
  plk1:a = pluck(1, fqc * 0.998, 100, 0, 1)
  plk2:a = pluck(1, fqc * 1.002, 100, 0, 1)
  del2:a = delay(plk2, 0.01)
  aout:a = rezzy((plk1 + del2) / 2, fco, rez)

  // when the time runs out go to the next step of the sequence and reinitialize the envelopes.
  timout 0, i(dur1), cont1
  step = int(frac((step + 1) / steps) * steps + 0.5) + 0.1
  // printk    .1, kstep
  reinit loop1

cont1:

  zaw aout * dclick * kamp, ioutch
  // outs      aout*kdclick*kamp, aout*kdclick*kamp

endin

// digital delay
instr 15

  dur:i = p3
  iamp:i = p4
  time:i = p5
  fdbk:i = p6
  iinch:i = p7
  ioutch:i = p8

  aout:a init 0
  aamp:a = linseg:a(0, 0.002, iamp, dur - 0.04, iamp, 0.002, 0)
  sig:a = zar(iinch)
  del:a = delay(fdbk * aout, time)
  aout = del + sig
  zaw aout * aamp, ioutch

endin

// spatial audio
// coded by hans mikelson october 1998
// this spatial audio system included the following features:
// 1. moving sound source with table supplied moving x and y coordinates
// 2. volume decreases as 1/r^2
// 3. filtering of sound due to air absorption
// 4. doppler effect due to moving sound
// 5. simplified hrtf for head shadow filtering
// 6. inter ear time delay
// 7. speaker cross-talk cancellation based on both inter ear time delay & head shadowing
instr 20

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  exl:i = p5                                              // fixed left ear location x coordinate
  exr:i = exl + 0.23                                      // fixed right ear location x coordinate
  iey:i = p6                                              // fixed ear location y coordinate (facing +y axis)
  sxtab:i = p7                                            // moving source table for x coordinate in m
  sytab:i = p8                                            // moving source table for y coordinate in m
  iinch:i = p9                                            // audio input channel
  hrtabl:i = p10                                          // head shadowing filter for left ear
  hrtabr:i = p11                                          // head shadowing filter for right ear
  imax:i = 500                                            // maximum delay time in ms
  ipi:i = 3.14159265                                      // PI
  ics:i = 0.333                                           // approx. speed of sound in m/ms

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // declick enevelope

  ksx:k = oscili:k(1, 1 / dur, sxtab)                     // moving source x
  ksy:k = oscili:k(1, 1 / dur, sytab)                     // moving source y

  smexl:k = ksx - exl                                     // delta x left
  smexr:k = ksx - exr                                     // delta x right
  smey:k = ksy - iey                                      // delta y
  distl:k = sqrt(smexl * smexl + smey * smey)             // distance from left ear to source
  distr:k = sqrt(smexr * smexr + smey * smey)             // distance from right ear to source
  distlnz:k = (distl == 0 ? 1 : distl)                    // avoid divide by zero problem
  distrnz:k = (distr == 0 ? 1 : distr)                    // avoid divide by zero problem

  angl:k = cosinv(smexl / distlnz)                        // get the magnitude of the angle (0 to pi)
  angr:k = cosinv(smexr / distrnz)                        // get the magnitude of the angle (0 to pi)
  smeynz:k = (smey == 0 ? 1 : smey)                       // make sure it is not zero
  sign:k = smeynz / abs(smeynz) / 2 / ipi                 // get the sign
  anglel:k = angl * sign                                  // get the true angle -pi to pi
  angler:k = angr * sign                                  // get the true angle -pi to pi
  dd4l:k = distl / 4                                      // factor for distance and air absorption
  dd4r:k = distr / 4                                      // factor for distance and air absorption

  ain:a = zar(iinch)                                      // input audio

  doppl:a = vdelay3(ain / (1 + distl * distl), distl / ics, imax) // volume decreases as distance^2.
  doppr:a = vdelay3(ain / (1 + distr * distr), distr / ics, imax) // volume decreases as distance^2.
  // arrival time is delayed by speed of sound, doppler effect
  fltail:a = pareq(doppl, 20000 / (1 + dd4l), 1 / (1 + dd4l), 0.707, 2) // air absorption of distant sound
  fltair:a = pareq(doppr, 20000 / (1 + dd4r), 1 / (1 + dd4r), 0.707, 2) // AIR ABSORPTION OF DISTANT sound

  khrtfl:k = tablei:k(anglel, hrtabl, 1, 0.5)             // get the "poor mans" hrtf for left ear
  khrtfr:k = tablei:k(angler, hrtabr, 1, 0.5)             // get the "poor mans" hrtf for right ear

  ahrtfl:a = butterlp(fltail, khrtfl)                     // apply the filter for head shadowing left ear
  ahrtfr:a = butterlp(fltair, khrtfr)                     // apply the filter for head shadowing right ear

  sctcl:a = butterlp(ahrtfl, 8000)                        // simplified head shadowing for speaker cross-talk
  sctcr:a = butterlp(ahrtfr, 8000)                        // simplified head shadowing for speaker cross-talk

  sctcdl:a = delay(sctcl, 0.0003)                         // speaker cross-talk cancellation delay left
  sctcdr:a = delay(sctcr, 0.0003)                         // speaker cross-talk cancellation delay right

  outs (ahrtfl - sctcdr * 0.4) * kamp, (ahrtfr - sctcdl * 0.4) * kamp // cancel speaker cross-talk and ouput

  // zacl      iinch, iinch             ; CLEAN UP THE ZAK CHANNEL

endin

// spatial audio
// coded by hans mikelson october 1998
// this spatial audio system included the following features:
// 1. moving sound source with table supplied moving x and y coordinates
// 2. volume decreases as 1/r^2
// 3. filtering of sound due to air absorption
// 4. doppler effect due to moving sound
// 5. simplified hrtf for head shadow filtering
// 6. inter ear time delay
// 7. speaker cross-talk cancellation based on both inter ear time delay & head shadowing
instr 21

  dur:i = p3                                              // duration
  iamp:i = p4                                             // amplitude
  exl:i = p5                                              // fixed left ear location x coordinate
  exr:i = exl + 0.23                                      // fixed right ear location x coordinate
  iey:i = p6                                              // fixed ear location y coordinate (facing +y axis)
  sxtab:i = p7                                            // moving source table for x coordinate in m
  sytab:i = p8                                            // moving source table for y coordinate in m
  iinch:i = p9                                            // audio input channel
  hrtabl:i = p10                                          // head shadowing filter for left ear
  hrtabr:i = p11                                          // head shadowing filter for right ear
  imax:i = 500                                            // maximum delay time in ms
  ipi:i = 3.14159265                                      // PI
  ics:i = 0.333                                           // approx. speed of sound in m/ms
  loop:i = p12

  kamp:k = linseg:k(0, 0.002, iamp, dur - 0.004, iamp, 0.002, 0) // declick enevelope

  ksx:k = oscili:k(1, loop / dur, sxtab)                  // moving source x
  ksy:k = oscili:k(1, loop / dur, sytab)                  // moving source y

  smexl:k = ksx - exl                                     // delta x left
  smexr:k = ksx - exr                                     // delta x right
  smey:k = ksy - iey                                      // delta y
  distl:k = sqrt(smexl * smexl + smey * smey)             // distance from left ear to source
  distr:k = sqrt(smexr * smexr + smey * smey)             // distance from right ear to source
  distlnz:k = (distl == 0 ? 1 : distl)                    // avoid divide by zero problem
  distrnz:k = (distr == 0 ? 1 : distr)                    // avoid divide by zero problem

  angl:k = cosinv(smexl / distlnz)                        // get the magnitude of the angle (0 to pi)
  angr:k = cosinv(smexr / distrnz)                        // get the magnitude of the angle (0 to pi)
  smeynz:k = (smey == 0 ? 1 : smey)                       // make sure it is not zero
  sign:k = smeynz / abs(smeynz) / 2 / ipi                 // get the sign
  anglel:k = angl * sign                                  // get the true angle -pi to pi
  angler:k = angr * sign                                  // get the true angle -pi to pi
  dd4l:k = distl / 4                                      // factor for distance and air absorption
  dd4r:k = distr / 4                                      // factor for distance and air absorption

  ain:a = zar(iinch)                                      // input audio

  doppl:a = vdelay3(ain / (1 + distl * distl), distl / ics, imax) // volume decreases as distance^2.
  doppr:a = vdelay3(ain / (1 + distr * distr), distr / ics, imax) // volume decreases as distance^2.
  // arrival time is delayed by speed of sound, doppler effect
  fltail:a = pareq(doppl, 20000 / (1 + dd4l), 1 / (1 + dd4l), 0.707, 2) // air absorption of distant sound
  fltair:a = pareq(doppr, 20000 / (1 + dd4r), 1 / (1 + dd4r), 0.707, 2) // air absorption of distant sound

  khrtfl:k = tablei:k(anglel, hrtabl, 1, 0.5)             // get the "poor mans" hrtf for left ear
  khrtfr:k = tablei:k(angler, hrtabr, 1, 0.5)             // get the "poor mans" hrtf for right ear

  ahrtfl:a = butterlp(fltail, khrtfl)                     // apply the filter for head shadowing left ear
  ahrtfr:a = butterlp(fltair, khrtfr)                     // apply the filter for head shadowing right ear

  sctcl:a = butterlp(ahrtfl, 8000)                        // simplified head shadowing for speaker cross-talk
  sctcr:a = butterlp(ahrtfr, 8000)                        // simplified head shadowing for speaker cross-talk

  sctcdl:a = delay(sctcl, 0.0003)                         // speaker cross-talk cancellation delay left
  sctcdr:a = delay(sctcr, 0.0003)                         // speaker cross-talk cancellation delay right

  outs (ahrtfl - sctcdr * 0.4) * kamp, (ahrtfr - sctcdl * 0.4) * kamp // cancel speaker cross-talk and ouput

  // zacl      iinch, iinch        ; CLEAN UP THE ZAK CHANNEL

endin

// 4 delay multiple feedback reverb
instr 36

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 4
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  fco4:i = p7 * p9 / (p9 + p12 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  tim4:i = p12 / 1000
  ioutch:i = p13
  fchp:i = p14

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0
  flt4:a init 0

  // asig          zar       iinch
  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)

  del1:a = delay(sig + (flt1 + flt2 - flt3 - flt4) * fdbk, tim1) // loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3 + flt4) * fdbk, tim2) // loop 2
  del3:a = delay(sig + (flt1 - flt2 + flt3 - flt4) * fdbk, tim3) // loop 3
  del4:a = delay(sig + (-flt1 - flt2 + flt3 + flt4) * fdbk, tim4) // loop 4

  // Fc, Vol, Q
  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)
  flt3 = pareq(del3, fco3, 0.5, 0.4, 2)
  flt4 = pareq(del4, fco4, 0.5, 0.4, 2)

  // arvb          reverb2   aflt1+aflt2+aflt3+aflt4, .5, .5
  // aout          butterhp  arvb, 140 ; Combine outputs
  aout:a = butterhp(flt1 + flt2 + flt3 + flt4, 140)       // combine outputs

  zaw aout, ioutch

endin

// 3 delay multiple feedback reverb
instr 37

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 3
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  fco3:i = p7 * p9 / (p9 + p11 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  tim3:i = p11 / 1000
  ioutch:i = p12

  flt1:a init 0
  flt2:a init 0
  flt3:a init 0

  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)
  // asig          zar       iinch

  del1:a = delay(sig + (flt1 - flt2 - flt3) * fdbk, tim1) // loop 1
  del2:a = delay(sig + (-flt1 + flt2 - flt3) * fdbk, tim2) // loop 2
  del3:a = delay(sig + (-flt1 - flt2 + flt3) * fdbk, tim3) // loop 3

  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)
  flt3 = pareq(del3, fco3, 0.5, 0.4, 2)

  // arvb          reverb2   aflt1+aflt2+aflt3, .5, .5
  aout:a = butterhp(flt1 + flt2 + flt3, 140)              // combine outputs
  zaw aout, ioutch

endin

// 2 delay multiple feedback reverb
instr 38

  dur:i = p3
  amp:i = p4
  iinch:i = p5
  fdbk:i = p6 / 2
  fco1:i = p7
  fco2:i = p7 * p9 / (p9 + p10 * (1 - p8))
  tim1:i = p9 / 1000
  tim2:i = p10 / 1000
  ioutch:i = p11

  flt1:a init 0
  flt2:a init 0

  sig1:a = zar(iinch)
  sig:a = reverb2(sig1, 0.5, 1)
  // asig          zar       iinch

  del1:a = delay(sig + (flt1 - flt2) * fdbk, tim1)
  del2:a = delay(sig + (flt2 - flt1) * fdbk, tim2)

  flt1 = pareq(del1, fco1, 0.5, 0.4, 2)
  flt2 = pareq(del2, fco2, 0.5, 0.4, 2)

  // aout          butterhp  arvb, 140 ; Combine outputs
  aout:a = butterhp(flt1 + flt2, 140)
  zaw aout, ioutch

endin

// output for mono reverb
instr 90

  dur:i = p3
  igain:i = p4
  iinch:i = p5

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  ain:a = zar(iinch)
  outs ain * dclik, -ain * dclik                          // inverting one side makes the sound
endin                                                     // seem to come from all around you.

// this may cause some problems with certain
// surround sound systems

// output for stereo reverb
instr 91

  dur:i = p3
  igain:i = p4
  inch1:i = p5
  inch2:i = p6

  dclik:k = linseg:k(0, 0.002, igain, dur - 0.004, igain, 0.002, 0)

  in1:a = zar(inch1)
  in2:a = zar(inch2)
  outs in1 * dclik, in2 * dclik

endin

// clear ZAK
instr 99
  zacl 0, 50
endin
</CsInstruments>
<CsScore>
// DRUMS
// ENVELOPE
f 10 0 1025 -7 4 128 3 128 2.5 256 1.5 513 .5  // ACCENT ENVELOPE
//  Sta Dur  Amp Rate Table OutKCh
i 2 0   51.2 1   1    10    1
// Drums : 0=hihat, 1=tap, 2=bass, 3=ks snare, 4=fmboink, 5=sweep, 6=ringmod1, 7=thunder, 8=kick
//               1   2   3   4   5   6   7   8   9   10  11  12  13  14  15  16  17  18  19  20  21  22  23  24
//  Sta Dur  Amp  DurTab DrumTab Accent AmpTab Speed Steps InKCh OutCh
i 4 0   51.2 .122 21     22      23     24     3     18    1     1

// DELAY
//     Sta   Dur   Amp  Time  FeedBk  InCh  OutCh
// I15  0.01  12.8  1    .4    .3      1     2

f 10 0 1025 -7 10 129 10 128 10 256 10 256 10 128 10 128 10  // MOVING SOURCE X
//   Sta  Dur  Amp EarX EarY SourceX SourceY InCh HRTFL HRTFR
i 20 0.01 51.2 20  10   10   10      11      1    4     5

// LIVE LARGE ROOM REVERB
//     Sta   Dur    Amp  InCh  FdBack   Fco1  Fadj  Time1  Time2  Time3  OutCh
// I37  0.01  51.2   .1   1     .9       8070  .8    98     184    373    3
// I37  0.01  51.2   .1   1     .9       8260  .8    91     182    377    4
//     Sta   Dur    Amp  InCh1  InCh2
// i91  0.01  51.2   .2   3      4
i 99 0.01 51.2
</CsScore>
</CsoundSynthesizer>
