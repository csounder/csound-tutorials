<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-multi-fx-3000-modern.csd: Multi-FX 3000
// Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, 1, 128, 1, 128, .4, 256, .2, 256, .1, 256, .01)
Tab2@global:i = ftgen(2, 0, 1025, 7, 1, 256, 1, 512, .01, 257, .01)
Tab3@global:i = ftgen(3, 0, 1025, 7, 1, 128, .5, 128, .3, 256, .2, 256, .1, 257, .01)
Tab4@global:i = ftgen(4, 0, 8192, 8, -.8, 336, -.78, 800, -.7, 5920, .7, 800, .78, 336, .8)
Tab5@global:i = ftgen(5, 0, 8192, 7, -.8, 934, -.79, 934, -.77, 934, -.64, 1034, -.48, 520, .47, 2300, .48, 1536, .48)
Tab7@global:i = ftgen(7, 0, 1025, 7, 1, 128, 1, 128, .8, 256, .6, 256, .1, 257, .01)
Tab8@global:i = ftgen(8, 0, 8192, -7, 50, 1024, 300, 1024, 50, 2048, 300, 4096, 40)
Tab9@global:i = ftgen(9, 0, 8192, -7, 12, 1024, 10, 1024, 12, 2048, 10, 4096, 18)
Tab10@global:i = ftgen(10, 0, 8192, 10, 1)
Tab20@global:i = ftgen(20, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
Tab21@global:i = ftgen(21, 0, 1024, 7, 1, 1024, 0)
Tab11@global:i = ftgen(11, 0, 16, -2, 270, 2290, 3010, 730, 1090, 2440, 300, 870, 2240, 570, 840, 2410, 660, 1720, 2410, 0)
Tab12@global:i = ftgen(12, 0, 16, -2, 310, 2790, 3310, 850, 1220, 2810, 370, 950, 2670, 590, 920, 2710, 760, 2050, 2850, 0)
Tab13@global:i = ftgen(13, 0, 16, -2, 370, 3200, 3730, 1030, 1370, 3170, 430, 1170, 3260, 680, 1060, 3180, 1010, 2320, 3320, 0)
Tab14@global:i = ftgen(14, 0, 16, -2, -4, -24, -28, -1, -5, -28, -3, -19, -43, 0, -7, -34, -1, -12, -22, 0)
Tab15@global:i = ftgen(15, 0, 8, -2, 1, 0, 0, 2, 1, 1, 2, 2)
Tab16@global:i = ftgen(16, 0, 4, -2, 100, 200, 400, 1400)
Tab17@global:i = ftgen(17, 0, 4, -2, 59, 64, 62, 59)

// multi-fx 3000

// adapted for live performance from MIKELSON'S MULTI-FX SYSTEM

ga_L@global:a init 0
ga_R@global:a init 0

zakinit 30, 30

g_ctl11@global:k init 0
g_ctl12@global:k init 0
g_ctl13@global:k init 0
g_ctl14@global:k init 0
g_ctl15@global:k init 0
g_ctl16@global:k init 0
g_ctl17@global:k init 0
g_ctl18@global:k init 0
g_ctl19@global:k init 0
g_ctl20@global:k init 0
g_ctl21@global:k init 0
g_ctl22@global:k init 0
g_ctl23@global:k init 0
g_ctl24@global:k init 0
g_ctl25@global:k init 0
g_ctl26@global:k init 0
g_ctl27@global:k init 0
g_ctl28@global:k init 0
g_ctl29@global:k init 0
g_ctl30@global:k init 0

// audio in / control
instr 3001

  ioutch:i = p4                           // output channel
  al:a = diskin2:a("fox.wav", 1, 0, 1)    // the live input
  al = al * 32768
  ar:a = al
  zawm al, ioutch                         // write to output

  g_ctl11 = midictrl:k(11)
  g_ctl12 = midictrl:k(12)
  g_ctl13 = midictrl:k(13)
  g_ctl14 = midictrl:k(14)
  g_ctl15 = midictrl:k(15)
  g_ctl16 = midictrl:k(16)
  g_ctl17 = midictrl:k(17)
  g_ctl18 = midictrl:k(18)
  g_ctl19 = midictrl:k(19)
  g_ctl20 = midictrl:k(20)
  g_ctl21 = midictrl:k(21)
  g_ctl22 = midictrl:k(22)
  g_ctl23 = midictrl:k(23)
  g_ctl24 = midictrl:k(24)
  g_ctl25 = midictrl:k(25)
  g_ctl26 = midictrl:k(26)
  g_ctl27 = midictrl:k(27)
  g_ctl28 = midictrl:k(28)
  g_ctl29 = midictrl:k(29)
  g_ctl30 = midictrl:k(30)

endin

// compressor/limiter

instr 3011
  fqc:i = 1 / p4                          // RMS calculation frequency
  deltm:i = p5                            // delay time to apply compression to initial dynamics
  itab:i = p6                             // compressor/limiter table
  postgain:i = p7                         // post gain
  iinch:i = p8                            // input channel
  ioutch:i = p9                           // output channel

  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0) // amp envelope to declick
  sig:a = zar(iinch)                      // read input channel
  amp:k = rms(sig, fqc)                   // find RMS level
  ampn:k = amp / 30000                    // normalize RMS level 0-1.
  kcomp:k = tablei:k(ampn, itab, 1, 0)    // look up compression value in table
  del1:a delayr deltm                     // DELAY FOR THE INPUT DELAY TIME, 1/ifqc/2 IS TYPICAL
  delayw sig                              // write to delay line
  acomp:a = kcomp * del1 * postgain       // compress the delayed signal and post gain,

  if (g_ctl20 < 63) then                  // control assign
  zaw acomp * env, ioutch                 // declick and write to output channel
  else
  zaw sig, ioutch                         // bypass
  endif
endin

// de-esser
instr 3012
  fqc:i = 1 / p4                          // RMS calculation frequency
  deltm:i = p5                            // DELAY TIME IS USUALLY 1/fqc/2
  itab:i = p6                             // de-ess table
  fco:i = p7                              // cut off frequency
  postgain:i = p8                         // post gain
  iinch:i = p9                            // input channel
  ioutch:i = p10                          // output channel

  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0) // declick envelope
  sig:a = zar(iinch)                      // read input channel
  filt:a = butterhp(sig, fco)             // high pass filter the signal
  amp:k = rms(filt, fqc)                  // calculate RMS on the high pass signal
  ampn:k = amp / 30000                    // normalize RMS 0-1
  kcomp:k = tablei:k(ampn, itab, 1, 0)    // look up de-esser value in table
  del1:a delayr deltm                     // delay signal for delay time
  delayw sig
  acomp:a = kcomp * del1 * postgain       // apply de-ess and post gain

  if (g_ctl17 > 63) then                  // control assign
  zaw acomp * env, ioutch                 // declick and write to output channel
  else
  zaw sig, ioutch                         // bypass
  endif
endin

// tube distortion
instr 3013
  gaini:i = p4                            // pre gain
  gainf:i = p5                            // post gain
  duty:i = p6                             // duty cycle offset
  slope:i = p7                            // slope offset
  itable:i = p8                           // waveshaping table
  zin:i = p9                              // input channel
  zout:i = p10                            // output channel

  sign:a init 0                           // delayed signal
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  sig:a = zar(zin)                        // read input channel
  sign init 0                             // delayed signal
  old:a = sign                            // save the last signal
  sign = gaini * sig / 60000              // normalize the signal
  aclip:a = tablei:a(sign, itable, 1, 0.5) // read the waveshaping table
  aclip = gainf * aclip * 15000           // re-amplify the signal
  temp:a delayr 0.1                       // amplitude and slope based delay
  aout:a = deltapi((2 - duty * sign) / 1500 + slope * (sign - old) / 300)
  delayw aclip

  if (g_ctl20 > 63) then                  // control assign
  zaw aout, zout                          // write to output channel
  else
  zaw sig, zout                           // bypass
  endif

endin

// distortion feedback generator
instr 3014
  gaini:i = p4                            // pre gain
  gainf:i = p5                            // post gain
  duty:i = p6                             // duty cycle shift
  tabd:i = p7                             // distortion table
  resfqc:i = p8                           // resonance frequency
  deltim:i = p9                           // feedback delay time
  feedbk:i = p10                          // feedback gain
  tabc:i = p11                            // limiter table
  zin:i = p12                             // input channel
  zout:i = p13                            // output channel

  sign:a init 0                           // initialize last value
  dclick:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0) // ramp feedback in and out
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  sig:a = zar(zin)                        // read input channel
  sign init 0                             // initialize last value
  amt:k = (g_ctl25 / 127)                 // control feedback amount
  amts:k = portk(amt, 0.1)                // smooth controller
  amp = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  fdbk:a = sig / 100                      // reduce original signal
  del1:a delayr deltim                    // feed back delay
  filt:a = butterbp(del1, resfqc, resfqc / 4) // filter the delayed signal
  amprms:k = rms(filt)                    // find RMS level
  ampn:k = amprms / 30000                 // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)     // look up compression value in table
  delayw fdbk + comp * feedbk * filt * amts // add limited feedback
  old:a = sign                            // save the old value
  sign = (filt) / 60000                   // normalize
  aclip:a = tablei:a(sign, tabd, 1, 0.5)  // waveshape with distortion table
  aclip = gainf * aclip * 15000           // rescale
  temp:a delayr 0.1                       // amplitude based delays
  aout:a = deltapi((2 - duty * sign) / 1500 + duty * (sign - old) / 300)
  delayw aclip

  zaw sig + (aout / 2), zout              // write to the output channels

endin

// low pass resonant filter
instr 3015
  dur:k = p4                              // sweep time
  tab1:i = p5                             // cut-off frequency
  tab2:i = p6                             // resonance
  lpmix:i = p7                            // low-pass signal multiplier
  rzmix:i = p8                            // resonance signal multiplier
  zin:i = p9                              // input channel
  zout:i = p10                            // output channel
  fco:k = oscil:k(1, 1 / dur, tab1)       // cut-off frequency envelope from table
  fcort:k = sqrt(fco)                     // needed for the filter
  rezo:k = oscil:k(1, 1 / dur, tab2)      // resonance envelope from table
  rez:k = rezo * fco / 500                // add more resonance at high fco
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick
  axn:a = zar(zin)                        // read input channel
  ka1:k = 1000 / rez / fco - 1            // compute filter coeff. a1
  ka2:k = 100000 / fco / fco              // compute filter coeff. a2
  kb:k = 1 + ka1 + ka2                    // compute filter coeff. b
  ay1:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // use the non-linear filter
  ay:a = nlfilt(ay1 / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // as an ordinary filter
  a1lp:k = 1000 / fco - 1                 // resonance of 1 is a low pass filter
  a2lp:k = 100000 / fco / fco
  blp:k = 1 + a1lp + a2lp
  y1lp:a = nlfilt(axn / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1) // low-pass filter
  ylp:a = nlfilt(y1lp / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1)
  yrez:a = ay - ylp                       // ExtRACT THE RESONANCE PART
  yrz:a = yrez / fco                      // use lower amplitudes at higher fco
  ay2:a = ylp * 6 * lpmix + yrz * 300 * rzmix // scale the low pass and resonance separately

  if (g_ctl13 > 63) then                  // control assign
  zaw ay2, zout                           // write to the output channel
  else
  zaw axn, zout                           // bypass
  endif
endin

// Auto Wah
instr 3016

  rate:k = p4                             // auto wah rate
  depth:i = p5                            // low pass depth
  low:i = p6                              // minimum frequency
  fmix:i = p7 / 1000                      // formant mix
  tab1:i = p8                             // wave form table
  zin:i = p9                              // input channel
  zout:i = p10                            // output channel

  osc1:k = oscil:k(0.5, rate, tab1, 0.25) // oscilator
  osc2:k = osc1 + 0.5                     // rescale for 0-1
  osc3:k = osc2                           // formant depth 0-1
  lopass:k = depth * osc2 + low           // low pass filter range
  form1:k = 430 * osc2 + 300              // formant 1 range
  amp1:k = ampdb(-2 * osc3 + 59) * fmix   // formant 1 level
  form2:k = 220 * osc2 + 870              // formant 2 range
  amp2:k = ampdb(-14 * osc3 + 55) * fmix  // formant 2 level
  form3:k = 200 * osc2 + 2240             // formant 3 range
  amp3:k = ampdb(-15 * osc3 + 32) * fmix  // formant 3 level
  sig:a = zar(zin)                        // read input channel
  filt:a = butterlp(sig, lopass)          // low pass filter
  res1:a = reson(filt, form1, form1 / 8)  // compute some formants
  res2:a = reson(filt, form2, form1 / 8)  // to add character to the
  res3:a = reson(filt, form3, form1 / 8)  // sound
  resbal1:a = balance(res1, filt)         // adjust formant levels
  resbal2:a = balance(res2, filt)
  resbal3:a = balance(res3, filt)

  if (g_ctl14 > 63) then                  // control assign
  zaw filt + amp1 * resbal1 + amp2 * resbal2 + amp3 * resbal3, zout
  else
  zaw sig, zout
  endif
endin

// Talk-Box
instr 3017
  rate:k = p4                             // vowel rate
  xtab:i = p5                             // index table
  frmtab:i = p6                           // formant table
  amptab:i = p7                           // formant amplitude table
  zin:i = p8                              // input channel
  zout:i = p9                             // output channel

  ptime:k = rate / 128                    // time to slide half way to next formant set
  declick:k = linseg:k(1, p3 - 0.002, 1, 0.002, 0) // declick
  formi:k = oscil:k(1, 1 / rate, xtab)    // read the formant index table
  kform1:k = table:k(3 * formi, frmtab)   // read the first formant frequency
  db1:k = table:k(3 * formi, frmtab)      // read the first formant db's
  amp1:k = dbamp(60 + db1) / 200          // convert from decibels to amplitude
  kform2:k = table:k(3 * formi + 1, frmtab) // read the second formant frequency
  db2:k = table:k(3 * formi + 1, frmtab)  // read the second formant db's
  amp2:k = dbamp(60 + db2) / 200          // convert db to amp
  kform3:k = table:k(3 * formi + 2, frmtab) // read the third formant frequency
  db3:k = table:k(3 * formi + 2, frmtab)  // read the third formnat db's
  amp3:k = dbamp(60 + db3) / 200          // convert db to amp
  frm1p:k = portk(kform1, ptime, 300)     // portamento to the next formant
  amp1p:k = portk(amp1, ptime, 0.15)      // portamento to the next amplitude
  frm2p:k = portk(kform2, ptime, 2000)    // repeat for second
  amp2p:k = portk(amp2, ptime, 0.15)
  frm3p:k = portk(kform3, ptime, 4000)    // and again for the third
  amp3p:k = portk(amp3, ptime, 0.15)
  sig:a = zar(zin)                        // output channel
  aform1:a = reson(sig, frm1p, frm1p / 8) // compute the three resonances
  aform2:a = reson(sig, frm2p, frm2p / 8)
  aform3:a = reson(sig, frm3p, frm3p / 8)
  bal1:a = balance(aform1, sig)           // adjust the levels
  bal2:a = balance(aform2, sig)
  bal3:a = balance(aform3, sig)
  aout:a = bal1 * amp1p + bal2 * amp2p + bal3 * amp3p // scale and sum

  if (g_ctl14 > 63) then                  // control assign
  zaw aout * declick, zout                // write to the output channel
  else
  zaw sig, zout                           // bypass
  endif

endin

// 3 band equalizer
instr 3018
  logain:i = p4                           // low gain
  midgain:i = p5 * 1.2                    // midrange gain
  higain:i = p6                           // high gain
  lofco:i = p7                            // low frequency cut-off
  hifco:i = p8                            // high frequency cut-off
  zin:i = p9                              // input channel
  zout:i = p10                            // output channel
  sig:a = zar(zin)                        // read from input channel
  losig:a = butterlp(sig, lofco)          // low pass filter
  tmpsig:a = butterhp(sig, lofco - lofco / 4) // high pass at low frequency cut-off
  midsig:a = butterlp(tmpsig, hifco + hifco / 4) // then low pass at high frequency cut-off
  hisig:a = butterhp(sig, hifco)          // hi pass filter
  aout:a = logain * losig + midgain * midsig + higain * hisig // apply gain and reconstruct signal

  if (g_ctl20 > 63) then                  // control assign
  zaw aout, zout                          // write to output channel
  else
  zaw sig, zout                           // bypass
  endif
endin

// resonator
instr 3019
  tabres:i = p4                           // resonance table
  tabdb:i = p5                            // amplitude table
  zin:i = p6                              // input channel
  zout:i = p7                             // output channel
  ires1:i = table:i(1, tabres)            // read the four resonance frequencies
  ires2:i = table:i(2, tabres)            // from the table
  ires3:i = table:i(3, tabres)
  ires4:i = table:i(4, tabres)
  db1:i = table:i(1, tabdb)               // read the amplitudes from the table
  db2:i = table:i(2, tabdb)
  db3:i = table:i(3, tabdb)
  db4:i = table:i(4, tabdb)
  amp1:i = dbamp(db1) / 300               // convert db to amplitude
  amp2:i = dbamp(db2) / 300
  amp3:i = dbamp(db3) / 300
  amp4:i = dbamp(db4) / 300
  sig:a = zar(zin)                        // read from input channel
  ares1:a = reson(sig, ires1, ires1 / 8)  // filter the resonances
  ares2:a = reson(sig, ires2, ires2 / 8)
  ares3:a = reson(sig, ires3, ires3 / 8)
  ares4:a = reson(sig, ires4, ires4 / 8)
  bal1:a = balance(ares1, sig)            // balance the resonances
  bal2:a = balance(ares2, sig)            // scale each and output
  bal3:a = balance(ares3, sig)
  bal4:a = balance(ares4, sig)

  if (g_ctl20 > 63) then                  // control assign
  zaw amp1 * bal1 + amp2 * bal2 + amp3 * bal3 + amp4 * bal4, zout
  else
  zaw sig, zout
  endif
endin

// vibrato
instr 3020

  amp:i = p4 / 1000                       // vibrato amplitude
  fqc:k = g_ctl21 / 16                    // p5 ; vibrato frequency
  tab1:i = p5                             // wave shape
  phase:i = p6                            // phase shift
  idelay:i = p7                           // delay time before vibrato begins
  rmptim:i = p8                           // ramp time for vibrato
  zin:i = p9                              // input channel
  zout:i = p10                            // output channel
  sig:a = zar(zin)                        // read input channel
  ramp:k = linseg:k(0, idelay, 0, rmptim, 1, p3 - idelay - rmptim, 1) // delay and ramp vibrato
  vib:k = portk((g_ctl21 / 127), 0.1)
  osc:k = oscil:k(ramp * amp * vib, fqc, tab1) // low frequency oscillator
  tmp:a delayr 3 * amp                    // delay the signal
  aout:a = deltapi(osc + 1.5 * amp)       // variable delay tap
  delayw sig

  zaw aout, zout                          // write to the output channel

endin

// tremelo
instr 3021
  amp:i = p4
  fqc:k = (g_ctl22 / 6)                   // p5
  tab1:i = p5
  phase:i = p6
  zin:i = p7
  zout:i = p8

  sig:a = zar(zin)
  osc:k = oscil:k(amp, fqc, tab1, phase)
  aout:a = sig * (osc + 1) / 2

  if (g_ctl12 > 63) then                  // control assign
  zaw aout, zout
  else
  zaw sig, zout
  endif
endin

// pitch shifter
instr 3022

  pshift:i = (p4 <= 1 ? p4 - 1 : p4 / 2)
  tab1:i = p5
  zin:i = p6
  zout:i = p7

  sig:a = zar(zin)

  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)
  pch:k, amp:k pvspitch fsig, 0.01

  if (pch > 0) then
  fqc:k = pch
  else
  fqc = 440
  endif

  osc:k = oscil:k(1 / fqc, fqc * pshift, tab1)
  tmp:a delayr 0.1
  aout:a = deltapi(osc + 1 / fqc)
  delayw sig

  if (g_ctl18 > 63) then                  // control assign
  zaw aout, zout
  else
  zaw sig, zout
  endif
endin

// ring modulator

instr 3023
  zin1:i = p4
  zin2:i = p5
  zout:i = p6
  sig1:a = zar(zin1)
  rmod:a = sig1 * sig1
  aout:a = balance(rmod, sig1 * 0.75)

  if (g_ctl18 > 63) then                  // control assign
  zaw aout, zout
  else
  zaw sig1, zout
  endif

endin

// panner
instr 3024
  amp:i = p4
  fqc:k = (g_ctl22 / 16)                  // p5
  tab1:i = p5
  phase:i = p6
  zin:i = p7
  zoutl:i = p8
  zoutr:i = p9

  sig:a = zar(zin)
  kpan:k = portk((g_ctl22 / 127), 0.1)
  osc:k = oscil:k(amp * kpan, fqc, tab1, phase)
  panl:k = (osc + 1) / 2
  panr:k = 1 - panl
  outl:a = sig * panl
  outr:a = sig * panr

  zaw outl, zoutl
  zaw outr, zoutr
endin

// flanger
instr 3030
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 1000
  phase:i = p10
  zin:i = p11
  zout:i = p12
  del1:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  sig1:a = sig + fdbk * del1
  osc1:a = oscil:a(depth, rate, wave, phase)
  osc2:a = osc1 + deloff
  temp:a delayr depth + deloff
  del1 = deltapi(osc2)
  delayw sig1
  aout:a = (mix * del1 + sig) / 2

  if (g_ctl19 > 63) then                  // control assign
  zaw aout, zout
  else
  zaw sig, zout
  endif

endin

// chorus
instr 3035
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  mix:i = p7
  deloff:i = p8 / 1000
  phase:i = p9
  zin:i = p10
  zout:i = p11
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  osc1:a = oscil:a(depth, rate, wave, phase)
  osc2:a = osc1 + deloff
  temp:a delayr depth + deloff
  del1:a = deltapi(osc2)
  delayw sig
  aout:a = (del1 * mix + sig) / 1.25 * amp

  // if (gk_ctl14 > 63) then ;CONTROL ASSIGN
  zaw aout, zout
  // else
  // zaw     asig, izout
  // endif

endin

// Phaser
instr 3037
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 1000
  phase:i = p10
  zin:i = p11
  zout:i = p12
  aout:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  sig1:a = sig + fdbk * aout
  osc1:k = oscil:k(depth, rate, wave, phase)
  osc2:k = osc1 + deloff
  temp:a delayr depth + deloff
  del1:a = deltapi(osc2)
  delayw sig1
  aout = del1 - fdbk * sig

  if (g_ctl18 > 63) then                  // control assign
  zaw aout / 2, zout
  else
  zaw sig, zout
  endif

endin

// delay
instr 3040
  tim1:i = p4
  fdbk1:i = p5
  xfdbk1:i = p6
  tim2:i = p7
  fdbk2:i = p8
  xfdbk2:i = p9
  amnt:k = p10
  zinl:i = p11
  zinr:i = p12
  zoutl:i = p13
  zoutr:i = p14
  outl:a init 0
  outr:a init 0
  sigl:a = zar(zinl)
  sigr:a = zar(zinr)
  outl delayr tim1
  delayw sigl + fdbk1 * outl + xfdbk1 * outr // sum delayed signal with original
  outr delayr tim2                        // and add cross-feedback signal.
  delayw sigr + fdbk2 * outr + xfdbk2 * outl

  if (g_ctl17 > 63) then                  // control assign
  zaw sigl + (outl * amnt), zoutl
  zaw sigr + (outr * amnt), zoutr
  else
  zaw sigl, zoutl
  zaw sigr, zoutr
  endif
endin

// reverb
instr 3045
  fblvl:k = p4
  fco:k = p5
  pitchm:i = p6
  amnt:k = p7
  zin1:i = p8
  zin2:i = p9
  zoutl:i = p10
  zoutr:i = p11

  sigl:a = zar(zin1)
  sigr:a = zar(zin2)
  outl:a, outr:a reverbsc sigl, sigr, fblvl, fco, sr, pitchm

  if (g_ctl16 > 63) then                  // control assign
  zaw sigl + (outl * amnt), zoutl
  zaw sigr + (outr * amnt), zoutr
  else
  zaw sigl, zoutl
  zaw sigr, zoutr
  endif
endin

// mixer section
instr 3099
  sig1:a = zar(p4)                        // p4 = ch1 IN
  gl1:i = p5 * p6                         // p5 = ch1 GAIN
  gr1:i = p5 * (1 - p6)                   // p6 = ch1 PAN
  sig2:a = zar(p7)                        // p7 = ch2 IN
  gl2:i = p8 * p9                         // p8 = ch2 GAIN
  gr2:i = p8 * (1 - p9)                   // p9 = ch2 PAN
  sigl:a = sig1 * gl1 + sig2 * gl2
  sigr:a = sig1 * gr1 + sig2 * gr2
  outs sigl / 32768, sigr / 32768
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// CURVES:
// COMPRESSION CURVE
// LIMITING CURVE
// DE-ESSER CURVE
// LIGHT TUBE DISTORTION
// HEAVY TUBE DISTORTION
// COMPRESSION CURVE

// FILTER FUNCTIONS:
// CUTOFF
// RESONANCE

// WAVE FORMS:
// SINE WAVE
// SQUARE WAVE
// SAW WAVE

// FORMANT FUNCTIONS:
// MALE
// FEMALE
// CHILD
// AMPLITUDES
// Formants 0="ee", 1="aah", 2="oo", 3="aw", 4="ae"

// RESONATOR FUNCTIONS
// ACOUSTIC GUITAR BODY RESONANCES
// AMPLITUDES IN dB.

// SIGNAL IN
i 3001 0 30 1
// 3011 COMPRESSOR
// COMPRESSOR/LIMITER
//     STA DUR RMSTIME DELTIME TABLE POSTGAIN INCH OUTCH
i 3011 0   30  .02     .01     1     1.5      1    1
// 3012 DE-ESSER
// DE-ESSER
//        sta  dur  rmstime  deltime  table  frequency  postgain  inch  outch
// I 3012  0    600  .02      .01      1      5000       1         1     1
// 3013 TUBE DISTORTION
// TUBE AMP
//     STA DUR PREGAIN POSTGAIN DUTYOFFSET SLOPESHIFT TABLE INCH OUTCH
i 3013 0   30  1       1        1          1          5     1    1
// 3014 FEEDBACK
// DISTORTION FEEDBACK
//     STA DUR PRAMP PSTAMP DUTY D-TAB RES DELAY FDBK C-TAB INCH OUTCH
i 3014 0   30  1     1      1    5     880 .02   1.4  7     1    1
// 3015 RESONANT LOW-PASS FILTER
//STA  DUR SWEEP TIME TABLE1 TABLE2 LPMIX RZMIX INCH OUTCH
i 3015 0   30    2    8      9      1     1.5   1    1
// 3016 AUTO WAH
//       sta  dur   w-rate  depth  minfqc  vocalmix  table  inch  outch
// I 3016 0   600   2.5      10000  250     1         10     1     1
// 3017 TALK BOX
//     STA DUR RATE I-TABLE F-TABLE A-TABLE INCH OUTCH
i 3017 0   30  10   15      12      14      1    1
// 3018 3 BAND EQUALIZER
//     STA DUR LOGAIN MIDGAIN HIGAIN LOFCO HIFCO INCH OUTCH
i 3018 0   30  1      .1      .3     5000  15000 1    1
// 3019 RESONATOR
//       sta  dur  restab  dbtab inch  outch
// i 3019 0    600  16       17  1     1
// 3020 VIBRATO
//STA  DUR AMP FQC TABLE PHASE DELAY RAMPTIME INCH OUTCH
i 3020 0   30  1   10    0     .5    .5       1    1
// 3021 TREMELO
//       sta  dur   amp  fqc  table  phase  inch  outch
// I 3021 0    600   .9        20     0      1     1
// 3022 PITCH SHIFTER
// PITCH SHIFTER (NEWFQC=SHIFT*FQC)
//       sta  dur  shift  table  inch  outch
// i 3022 0    600  2      21     1     1
// 3023 RING MOD
//        STA  DUR  INCH1  INCH2  OUTCH
// i 3023  0    600  1      2      1
// 3024 PANNER
// PANNER
//STA  DUR AMP FREQ TABLE PHASE INCH OUTCH1 OUTCH2
i 3024 0.0 30  .9   10    0     1    1      2
// 3030 FLANGER
// FLANGER
//       sta  dur  rate   depth   wave  feedbk  mix  delay  phase  inch  outch
// (.1-4)
i 3030 0 30 .5 .5 10 .8 1 1 0   1 1
i 3030 0 30 .5 .5 10 .8 1 1 .25 2 2
// 3035 CHORUS
// CHORUS
//       sta  dur  rate   depth   wave  mix  delay  phase  inch  outch
// (.1-4)
i 3035 0 30 .5 2 10 1 25 0   1 1
i 3035 0 30 .5 2 10 1 20 .25 2 2
// 3037 PHASER
// PHASER
//     STA DUR RATE DEPTH WAVE FEEDBK MIX DELAY PHASE INCH OUTCH
i 3037 0   30  .5   1     10   .5     1   2     0     1    1
i 3037 0   30  .5   1     10   .5     1   2     .25   2    2
// 3040 STEREO DELAY
// STEREO DELAY
//     STA DUR DELAY1 FEEDBK1 XFEEDBK1 DELAY2 FEEDBK2 XFEEDBK2 AMOUNT INCH1 INCH2 OUTCH1 OUTCH2
i 3040 0   30  .15    .1      .6       .25    .1      .6       .3     1     2     1      2
// 3045 STEREO REVERB
// STEREO REVERB
//     STA DUR FEEDBK CUTOFF PCHMOD AMOUNT INCH1 INCH2 OUTCH1 OUTCH2
i 3045 0   30  .85    12500  .6     .5     1     2     1      2
// 3099 MIXER
// MIXER
//     STA DUR CH1 GAIN PAN CH2 GAIN PAN
i 3099 0   30  1   1    1   2   1    0
</CsScore>
</CsoundSynthesizer>
