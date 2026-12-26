<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-filter-test-modern.csd: Compare Every Filter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                     | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                  // On/Off
gBalance@global:k init 0                // Balance On/Off

// value display boxes   label  | width | height | x | y

// counters       min | max | STEP1 | STEP2 | type | width | height |  x  | y | opcode
gscl@global:k init 1                    // Scaling mode, 0 to 2
gskip@global:k init 0                   // Init. 0=On 1=Off, 0 to 1
gnumlayer@global:k init 3               // Number of Layers, 1 to 500
gnpol@global:k init 2                   // Number of poles, 2 to 80
gkind@global:k init 0                   // Filter design, 0 to 3
gscl2@global:k init 0                   // Scaling, 0 to 1
// text boxes      itype, ifont, isize, iwidth, iheight, ix, iy

// text boxes      type | font | size | width | height | x |  y

// sliders                    min | max | exp | type |  disp   | width | height | x   | y
gkcf@global:k init 1000                 // Filter center frequency, 20 to 20000
gkbw@global:k init 1000                 // Bandwidth, 0.1 to 10000
gres@global:k init 0                    // Resonance, 0 to 1
gdist@global:k init 0                   // Distortion, 0 to 1
gamp@global:k init 1                    // Output amplitude scaling, 0 to 8
gPinkAmp@global:k init 0.6              // Input: Amplitude:, 0 to 1
gSawAmp@global:k init 0.4               // Input: Amplitude: 2, 0 to 1
gSawFrq@global:k init 100               // Input: Frequency:, 1 to 2000
gSqAmp@global:k init 0.4                // Input: Amplitude: 3, 0 to 1
gSqFrq@global:k init 100                // Input: Frequency: 2, 1 to 2000
gLiveGain@global:k init 0.5             // Input: Gain, 0 to 1
gpbr@global:k init 1                    // Pass band ripple, 0.1 to 50
gsba@global:k init -60                  // Stop band attenuation, -120 to -1
gasym@global:k init 0.5                 // Asymmetry, 0 to 0.5

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x  |  y | opcode | ins | starttim | dur
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// general_text_settings   size | font |  align | red | green | blue
// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gtype@global:k init 0
// general_text_settings   size | font |  align | red | green | blue
// text boxes     type | font | size | width | height |  x  | y

// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes          type | font | size | width | height | x | y

// end of fltk interface code

instr 1
  if gOnOff == 0 then                   // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                               // turn this instrument off
  endif                                 // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  kcf:k = portk(gkcf, porttime)         // smooth movement of slider variable
  kbw:k = portk(gkbw, porttime)         // smooth movement of slider variable
  // outputs opcode file           | speed | inskip | looping (0=off 1=on)
  if ginput == 0 then
  sigL:a, sigR:a diskin2 "Seashore.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file
  elseif ginput == 1 then
  PinkAmp:k = portk(gPinkAmp, porttime)
  sigL = pinkish(PinkAmp)
  sigR = sigL
  elseif ginput == 2 then
  VCOAmp:k = portk(gSawAmp, porttime)
  VCOFrq:k = portk(gSawFrq, porttime)
  sigL = vco2(VCOAmp, VCOFrq)
  sigR = sigL
  elseif ginput == 3 then
  VCOAmp = portk(gSqAmp, porttime)
  VCOFrq = portk(gSqFrq, porttime)
  sigL = vco2(VCOAmp, VCOFrq, 2, 0.5)
  sigR = sigL
  elseif ginput == 4 then
  sigL = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR = sigL
  else
  sigL = diskin2:a("loop.wav", 1, 0, 1)
  sigR = sigL
  endif
  kSwitch:k = changed(gscl, gskip, gnumlayer, gnpol, gpbr, gsba, gkind, gscl) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch == 1 then                  // if i-rate variable change trigger is '1'...
  reinit START                          // begin a reinitialisation pass from label 'start'
  endif
START:
  if gtype == 0 then                    // butlp
  resL:a = butlp(sigL, kcf, i(gskip))   // filter each channel separately
  resR:a = butlp(sigR, kcf, i(gskip))   // filter each channel separately
  elseif gtype == 1 then                // buthp
  resL = buthp(sigL, kcf, i(gskip))
  resR = buthp(sigR, kcf, i(gskip))
  elseif gtype == 2 then                // butbp
  resL = butbp(sigL, kcf, kbw, i(gskip))
  resR = butbp(sigR, kcf, kbw, i(gskip))
  elseif gtype == 3 then                // butbr
  resL = butbr(sigL, kcf, kbw, i(gskip))
  resR = butbr(sigR, kcf, kbw, i(gskip))
  elseif gtype == 4 then                // tone
  resL = tone(sigL, kcf, i(gskip))
  resR = tone(sigR, kcf, i(gskip))
  elseif gtype == 5 then                // tonex
  resL = tonex(sigL, kcf, i(gnumlayer), i(gskip))
  resR = tonex(sigR, kcf, i(gnumlayer), i(gskip))
  elseif gtype == 6 then                // atone
  resL = atone(sigL, kcf, i(gskip))
  resR = atone(sigR, kcf, i(gskip))
  elseif gtype == 7 then                // atonex
  resL = atonex(sigL, kcf, i(gnumlayer), i(gskip))
  resR = atonex(sigR, kcf, i(gnumlayer), i(gskip))
  elseif gtype == 8 then                // reson
  resL = reson(sigL, kcf, kbw, i(gscl), i(gskip))
  resR = reson(sigR, kcf, kbw, i(gscl), i(gskip))
  elseif gtype == 9 then                // resonr
  resL = resonr(sigL, kcf, kbw, i(gscl), i(gskip))
  resR = resonr(sigR, kcf, kbw, i(gscl), i(gskip))
  elseif gtype == 10 then               // resonz
  resL = resonz(sigL, kcf, kbw, i(gscl), i(gskip))
  resR = resonz(sigR, kcf, kbw, i(gscl), i(gskip))
  elseif gtype == 11 then               // areson
  resL = areson(sigL, kcf, kbw, i(gscl), i(gskip))
  resR = areson(sigR, kcf, kbw, i(gscl), i(gskip))
  elseif gtype == 12 then               // moogvcf2
  res:k = gres
  resL = moogvcf2(sigL, kcf, res)
  resR = moogvcf2(sigR, kcf, res)
  elseif gtype == 13 then               // moogladder
  res = gres
  resL = moogladder(sigL, kcf, res)
  resR = moogladder(sigR, kcf, res)
  elseif gtype == 14 then               // lpf18
  dist:k = gdist * 11
  res = gres
  resL = lpf18(sigL, kcf, gres, dist)
  resR = lpf18(sigR, kcf, gres, dist)
  elseif gtype == 15 then               // bqrez(lp)
  res = (gres * 19) + 1
  resL = bqrez(sigL, kcf, res, 0, i(gskip))
  resR = bqrez(sigR, kcf, res, 0, i(gskip))
  elseif gtype == 16 then               // bqrez(hp)
  res = (gres * 19) + 1
  resL = bqrez(sigL, kcf, res, 1, i(gskip))
  resR = bqrez(sigR, kcf, res, 1, i(gskip))
  elseif gtype == 17 then               // bqrez(bp)
  res = (gres * 19) + 1
  resL = bqrez(sigL, kcf, res, 2, i(gskip))
  resR = bqrez(sigR, kcf, res, 2, i(gskip))
  elseif gtype == 18 then               // bqrez(br)
  res = (gres * 19) + 1
  resL = bqrez(sigL, kcf, res, 3, i(gskip))
  resR = bqrez(sigR, kcf, res, 3, i(gskip))
  elseif gtype == 19 then               // clfilt(lp)
  resL = clfilt(sigL, kcf, 0, i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip))
  resR = clfilt(sigR, kcf, 0, i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip))
  elseif gtype == 20 then               // clfilt(hp)
  resL = clfilt(sigL, kcf, 1, i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip))
  resR = clfilt(sigR, kcf, 1, i(gnpol), i(gkind), i(gpbr), i(gsba), i(gskip))
  elseif gtype == 21 then               // lowpass2
  res = ((gres^2) * 149) + 1
  resL = lowpass2(sigL, kcf, res, i(gskip))
  resR = lowpass2(sigR, kcf, res, i(gskip))
  elseif gtype == 22 then               // lowres
  res = ((gres^2) * 149) + 1
  resL = lowres(sigL, (kcf / 5) - 4, res, i(gskip))
  resR = lowres(sigR, (kcf / 5) - 4, res, i(gskip))
  elseif gtype == 23 then               // lowresx
  res = ((gres^2) * 149) + 1
  resL = lowresx(sigL, (kcf / 4) - 4, res, i(gnumlayer), i(gskip)) // filter each channel separately
  resR = lowresx(sigR, (kcf / 4) - 4, res, i(gnumlayer), i(gskip)) // filter each channel separately
  elseif gtype == 24 then               // rezzy(lp)
  res = (gres * 99) + 1
  kcf = limit:k(kcf, 20, 10000)
  resL = rezzy(sigL, kcf, res, 0, i(gskip))
  resR = rezzy(sigR, kcf, res, 0, i(gskip))
  elseif gtype == 25 then               // rezzy(hp)
  res = (gres * 99) + 1
  kcf = limit:k(kcf, 20, 10000)
  resL = rezzy(sigL, kcf, res, 1, i(gskip))
  resR = rezzy(sigR, kcf, res, 1, i(gskip))
  elseif gtype == 26 then               // statevar(lp)
  res = (gres * 19) + 1
  hpL:a, resL, bpL:a, brL:a statevar sigL, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  hpR:a, resR, bpR:a, brR:a statevar sigR, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  elseif gtype == 27 then               // statevar(hp)
  res = (gres * 19) + 1
  resL, lpL:a, bpL, brL statevar sigL, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  resR, lpR:a, bpR, brR statevar sigR, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  elseif gtype == 28 then               // statevar(bp)
  res = (gres * 19) + 1
  hpL, lpL, resL, brL statevar sigL, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  hpR, lpR, resR, brR statevar sigR, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  elseif gtype == 29 then               // statevar(br)
  res = (gres * 19) + 1
  hpL, lpL, bpL, resL statevar sigL, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  hpR, lpR, bpR, resR statevar sigR, kcf, res, i(gnumlayer), i(gskip) // apply statevar filter to audio signal created in instrument 1, deal with each channel of the stereo signal separately
  elseif gtype == 30 then               // svfilter(lp)
  res = (gres * 40)
  resL, highL:a, bandL:a svfilter sigL, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  resR, highR:a, bandR:a svfilter sigR, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  elseif gtype == 31 then               // svfilter(hp)
  res = (gres * 40)
  kcf = limit:k(kcf, 20, 10000)
  lowL:a, resL, bandL svfilter sigL, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  lowR:a, resR, bandR svfilter sigR, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  elseif gtype == 32 then               // svfilter(bp)
  res = (gres * 40)
  kcf = limit:k(kcf, 20, 10000)
  lowL, highL, resL svfilter sigL, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  lowR, highR, resR svfilter sigR, kcf, res, i(gscl2) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  elseif gtype == 33 then               // tbvcf
  res = gres * 3
  dist = gdist * 2
  resL = tbvcf(sigL, kcf, res, dist, gasym, i(gskip))
  resR = tbvcf(sigR, kcf, res, dist, gasym, i(gskip))
  elseif gtype == 34 then               // rbjeq(lp)
  res = (((gres^2) * (0.05 - 0.0001)) + 0.0001) * kcf
  resL = rbjeq(sigL, kcf, 1, res, 1, 0 + i(gskip))
  resR = rbjeq(sigR, kcf, 1, res, 1, 0 + i(gskip))
  elseif gtype == 35 then               // rbjeq(hp)
  res = (((gres^2) * (0.05 - 0.0001)) + 0.0001) * kcf
  resL = rbjeq(sigL, kcf, 1, res, 1, 2 + i(gskip))
  resR = rbjeq(sigR, kcf, 1, res, 1, 2 + i(gskip))
  elseif gtype == 36 then               // rbjeq(bp)
  res = (((gres^2) * (0.05 - 0.0001)) + 0.0001) * kcf
  resL = rbjeq(sigL, kcf, 1, res, 1, 4 + i(gskip))
  resR = rbjeq(sigR, kcf, 1, res, 1, 4 + i(gskip))
  elseif gtype == 37 then               // rbjeq(br)
  res = (((gres^2) * (0.05 - 0.0001)) + 0.0001) * kcf
  resL = rbjeq(sigL, kcf, 1, res, 1, 6 + i(gskip))
  resR = rbjeq(sigR, kcf, 1, res, 1, 6 + i(gskip))
  endif
  time:i = 0

  time = 9999
  rireturn                              // return from reinitialisation pass to performance time passes
  if gBalance == 1 then
  resL = balance(resL, sigL)
  resR = balance(resR, sigR)
  endif
  outs resL * gamp, resR * gamp         // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
endin

instr 2
  kSwitch:k = changed(gscl, gtype)      // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch == 1 then                  // if i-rate variable change trigger is '1'...
  reinit UPDATE                         // begin a reinitialisation pass from label 'start'
  endif
UPDATE:

  if i(gtype) == 0 then                 // butlp
  elseif i(gtype) == 1 then             // buthp
  elseif i(gtype) == 2 then             // butbp

  elseif i(gtype) == 3 then             // butbr

  elseif i(gtype) == 4 then             // tone
  elseif i(gtype) == 5 then             // tonex

  elseif i(gtype) == 6 then             // atone
  elseif i(gtype) == 7 then             // atonex

  elseif i(gtype) == 8 then             // reson

  if i(gscl) == 0 then
  endif
  if i(gscl) == 1 then
  endif
  if i(gscl) == 2 then
  endif
  elseif i(gtype) == 9 then             // resonr

  if i(gscl) == 0 then
  endif
  if i(gscl) == 1 then
  endif
  if i(gscl) == 2 then
  endif
  elseif i(gtype) == 10 then            // resonz

  if i(gscl) == 0 then
  endif
  if i(gscl) == 1 then
  endif
  if i(gscl) == 2 then
  endif
  elseif i(gtype) == 11 then            // areson

  if i(gscl) == 0 then
  endif
  if i(gscl) == 1 then
  endif
  if i(gscl) == 2 then
  endif
  elseif i(gtype) == 12 then            // moogvcf2

  elseif i(gtype) == 13 then            // moogladder

  elseif i(gtype) == 14 then            // lpf18

  elseif i(gtype) == 15 then            // bqrez(lp)

  elseif i(gtype) == 16 then            // bqrez(hp)

  elseif i(gtype) == 17 then            // bqrez(bp)

  elseif i(gtype) == 18 then            // bqrez(br)

  elseif i(gtype) == 19 then            // clfilt(lp)

  elseif i(gtype) == 20 then            // clfilt(hp)

  elseif i(gtype) == 21 then            // lowpass2

  elseif i(gtype) == 22 then            // lowres

  elseif i(gtype) == 23 then            // lowresx

  elseif i(gtype) == 24 then            // rezzy(lp)

  elseif i(gtype) == 25 then            // rezzy(hp)

  elseif i(gtype) == 26 then            // statevar(lp)

  elseif i(gtype) == 27 then            // statevar(hp)

  elseif i(gtype) == 28 then            // statevar(bp)

  elseif i(gtype) == 29 then            // statevar(br)

  elseif i(gtype) == 30 then            // svfilter(lp)

  elseif i(gtype) == 31 then            // svfilter(hp)

  elseif i(gtype) == 32 then            // svfilter(bp)

  elseif i(gtype) == 33 then            // tbvcf

  elseif i(gtype) == 34 then            // rbjeq(lp)

  elseif i(gtype) == 35 then            // rbjeq(hp)

  elseif i(gtype) == 36 then            // rbjeq(bp)

  elseif i(gtype) == 37 then            // rbjeq(br)

  endif
endin
</CsInstruments>
<CsScore>
i 2 0 36

i 1 0 14
</CsScore>
</CsoundSynthesizer>
