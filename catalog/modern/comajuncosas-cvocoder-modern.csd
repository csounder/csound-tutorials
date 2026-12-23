<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-cvocoder-modern.csd: Channel Vocoder with String Machine
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 8, -2, 0, 1, 2, 3, 4, 5, 6, 7)
Tab3@global:i = ftgen(3, 0, 8, -2, 7, 6, 5, 4, 3, 2, 1, 0)
Tab4@global:i = ftgen(4, 0, 8, -2, 1, 6, 7, 4, 3, 5, 2, 0)
Tab5@global:i = ftgen(5, 0, 8, -2, 0, 0, 1, 1, 5, 7, 6, 4)
Tab6@global:i = ftgen(6, 0, 8, -2, 200, 265, 390, 550, 800, 1200, 1770, 2650, 3900, 4600)

zakinit 10, 10

instr 1                                      // "solina" string ensemble as the carrier
  amp:k = linen:k(1, 1, p3, 1)
  amp2:k = linen:k(1, 2, p3, 1)
  kpitch:k init cpspch(p4)

  lfo1:a = lfo:a(0.001, 0.8)
  lfo2:a = lfo:a(0.001, 0.56)

  buzz1:a = buzz(amp, kpitch * (1 + lfo1), sr / (2 * kpitch), 1, 0)
  saw1:a = filter2:a(buzz1, 1, 1, 1, -0.95)  // weak bass response
  buzz2:a = buzz(amp, kpitch * (1 - lfo2), sr / (2 * kpitch), 1, 0)
  saw2:a = filter2:a(buzz2, 1, 1, 1, -0.95)  // weak bass response
  buzz3:a = buzz(amp2, 2 * kpitch, sr / (4 * kpitch), 1, 0) // 8th higher
  saw3:a = filter2:a(buzz3, 1, 1, 1, -0.999)

  mix:a = 0.25 * (saw1 + saw2 + 2 * saw3)

  // add some chorus
  del1:a = lfo:a(0.01, 0.8)
  del1 = 0.04 * (1 + del1)
  del2:a = lfo:a(0.03, 0.7)
  del2 = 0.04 * (1 + del2)
  del3:a = lfo:a(0.02, 0.9)
  del3 = 0.04 * (1 + del3)
  flanger1:a = flanger(mix, del1, 0, 0.1)
  flanger2:a = flanger(mix, del2, 0, 0.1)
  flanger3:a = flanger(mix, del3, 0, 0.1)

  mix2:a = 0.5 * mix + 0.2 * (flanger1 + flanger2 + flanger3)
  // amix2         gauss     1                                            ;TEST WITH NOISE CARRIER
  zawm mix2, 0
  // out       amix2*4000
endin

instr 2                                      // another analog vocoder
  // coded by josep m comajuncosas / nov´98
  // features : 8 bands with assignable carrier & modulator inputs
  // flexible routing with the ZAK system and selectable freq. with table l.u.
  // improved freq. response with the addition of an unvocoded hi.freq. signal
  // to get the most of this instrument
  // record your voice slowly and clearly
  // reduct noise, compress a lot and normalise
  // adding reverb to your voice
  // before vocoding can be really cool. try it!

  // user settings here
  // routing table
  rft:i = 2
  // freq          table
  chfft:i = 6
  // filter poles
  poles:i = 6
  // RMS racking
  period:i = 60                              // 123
  // HP dry mix
  hpdry:i = 0.4

  // modulator input
  mod:a = soundin("hamlet.aif")
  mod = butterhp(mod, 30)
  // carrier       input
  carr:a = zar(0)

  // channels freq. setup
  if0:i = table:i(0, chfft)
  if1:i = table:i(1, chfft)
  if2:i = table:i(2, chfft)
  if3:i = table:i(3, chfft)
  if4:i = table:i(4, chfft)
  if5:i = table:i(5, chfft)
  if6:i = table:i(6, chfft)
  if7:i = table:i(7, chfft)

  // if0           =         cpspch(if0)
  // if1           =         cpspch(if1)
  // if2           =         cpspch(if2)
  // if3           =         cpspch(if3)
  // if4           =         cpspch(if4)
  // if5           =         cpspch(if5)
  // if6           =         cpspch(if6)
  // if7           =         cpspch(if7)

  // compute bandwidths
  bw1:i = if2 - if0
  bw2:i = if3 - if1
  bw3:i = if4 - if2
  bw4:i = if5 - if3
  bw5:i = if6 - if4
  bw6:i = if7 - if3

  // analyse modulator
  am0:a = tonex(mod, if0, poles)
  am1:a = resonx(mod, if1, bw1, poles, 1)
  am2:a = resonx(mod, if2, bw2, poles, 1)
  am3:a = resonx(mod, if3, bw3, poles, 1)
  am4:a = resonx(mod, if4, bw4, poles, 1)
  am5:a = resonx(mod, if5, bw5, poles, 1)
  am6:a = resonx(mod, if6, bw6, poles, 1)
  am7:a = atonex(mod, if7, poles)

  // get RMS from each mod. band
  rms0:k = rms(am0, period)
  rms1:k = rms(am1, period)
  rms2:k = rms(am2, period)
  rms3:k = rms(am3, period)
  rms4:k = rms(am4, period)
  rms5:k = rms(am5, period)
  rms6:k = rms(am6, period)
  rms7:k = rms(am7, period)

  // write RMS to ZAK space
  zkw rms0, 0
  zkw rms1, 1
  zkw rms2, 2
  zkw rms3, 3
  zkw rms4, 4
  zkw rms5, 5
  zkw rms6, 6
  zkw rms7, 7

  // analyse carrier
  ac0:a = tonex(carr, if0, poles)
  ac1:a = resonx(carr, if1, bw1, poles, 1)
  ac2:a = resonx(carr, if2, bw2, poles, 1)
  ac3:a = resonx(carr, if3, bw3, poles, 1)
  ac4:a = resonx(carr, if4, bw4, poles, 1)
  ac5:a = resonx(carr, if5, bw5, poles, 1)
  ac6:a = resonx(carr, if6, bw6, poles, 1)
  ac7:a = atonex(carr, if7, poles)

  // routing setup
  ir0:i = table:i(0, rft)
  ir1:i = table:i(1, rft)
  ir2:i = table:i(2, rft)
  ir3:i = table:i(3, rft)
  ir4:i = table:i(4, rft)
  ir5:i = table:i(5, rft)
  ir6:i = table:i(6, rft)
  ir7:i = table:i(7, rft)

  // band routing
  rmsr0:k = zkr(ir0)
  rmsr1:k = zkr(ir1)
  rmsr2:k = zkr(ir2)
  rmsr3:k = zkr(ir3)
  rmsr4:k = zkr(ir4)
  rmsr5:k = zkr(ir5)
  rmsr6:k = zkr(ir6)
  rmsr7:k = zkr(ir7)

  // balance carrier w. mod. signal
  ab0:a = gain(ac0, rmsr0, period)
  ab1:a = gain(ac1, rmsr1, period)
  ab2:a = gain(ac2, rmsr2, period)
  ab3:a = gain(ac3, rmsr3, period)
  ab4:a = gain(ac4, rmsr4, period)
  ab5:a = gain(ac5, rmsr5, period)
  ab6:a = gain(ac6, rmsr6, period)
  ab7:a = gain(ac7, rmsr7, period)

  // mix all balanced bands
  // + some of the original 7th channel
  // for better inteligibility
  mix:a = 0.125 * (ab0 + ab1 + ab2 + ab3 + ab4 + ab5 + ab6 + ab7 + hpdry * am7)

  outall mix * 10

  zacl 0, 0                                  // clear before next pass
endin
</CsInstruments>
<CsScore>
// BAND ROUTING : NORMAL SETTINGS
// INVERTED SETTINGS
// Random settings (you can even repeat a channel)

// VOCODER BAND FREQUENCIES
// F6 0 8 -2 7.09 8.05 9.01 9.09 10.05 11.01 11.09 12.05 13.01
// F6 0 8 -2 6.09 7.05 8.01 8.09 9.05 10.01 10.09 11.05 12.01

i 1 0 4 8.00 .24
i 1 0 . 8.07 .42
i 1 0 . 9.02 .23
i 1 0 . 9.05 .41
i 1 0 . 9.10 .14

i 1 3.9 4 7.07 .24
i 1 .   . 8.05 .42
i 1 .   . 8.10 .23
i 1 .   . 9.05 .41
i 1 .   . 9.09 .14

i 1 7.8 4 7.10 .24
i 1 .   . 8.09 .42
i 1 .   . 9.02 .23
i 1 .   . 9.05 .41
i 1 .   . 9.07 .14

i 1 11.7 4 7.05 .24
i 1 .    . 8.09 .42
i 1 .    . 8.10 .23
i 1 .    . 9.02 .41

i 2 0 21
s
// A PENTATONIC MODULATION
// NICE AURAL EFFECT
// RESSEMBLES A VOCODER
i 1 4 8  7.00  .4
i 1 4 8  9.02  .2
i 1 0 8  8.00  .24
i 1 0 8  8.07  .42
i 1 0 6  9.02  .23
i 1 0 5  9.05  .41
i 1 0 5  9.10  .14
i 1 3 5  9.04  .46
i 1 3 5  9.09  .29
i 1 6 5  9.04  .86
i 1 6 5  10.07 .67
i 1 6 5  6.00  .36
i 1 6 5  7.07  .82
i 2 0 13
e
</CsScore>
</CsoundSynthesizer>
