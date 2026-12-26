<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-scope-explorer-modern.csd: Waveform Explorer
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

gview@global:i = ftgen(1, 0, 1024, 10, 0)
gview2@global:i = ftgen(2, 0, 1024, 10, 0)
gview3@global:i = ftgen(3, 0, 1024, 10, 0)

gblank@global:i = ftgen(0, 0, 1024, 2, 0)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gcos@global:i = ftgen(0, 0, 131072, 9, 1, 1, 90)
guser@global:i = ftgen(0, 0, 4097, 10, 1, 1, 0, 1, 0, 0, 1, 0, 0, 0, 0, 0.1)

gwfn@global:i = ftgen(5, 0, 131072, 10, 1) // a sine wave
goctfn@global:i = ftgen(6, 0, 1024, -19, 1, 0.5, 270, 0.5) // a hanning-type window

gexp@global:i = ftgen(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5) // exponential curve

giwsizes@global:i[] = fillarray:i(256, 512, 1024, 2048, 4096, 8192, 16384, 32768)
gimaxbin@global:i[] = fillarray:i(2, 4, 8, 16, 32, 64)

gHanning@global:i = ftgen(0, 0, 4096, 20, 2, 1)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)

  gsrc@global:k init 1           // source, 1 to 22: Sine | VCO | Buzz | FM/PM/RM/AM | Hsboscil | PD Half X | PD Half Y | FOF | Bit Depth | S.R. Rate | pdclip | powershape | clip | hilbert | distort1 | grain | polynomial | chebyshevpoly | alpass/comb | squinewave | dust | gausstrig

  gwave@global:k init 1          // wave, 1 to 7: Sawtooth | Square/PWM | Saw./Tri./Ramp | Pulse [un-norm] | Integ.Saw | Square | Triangle
  gkpw@global:k = 0.5            // pw, 0.01 to 0.99

  gklp@global:k init 1           // lp, 1 to 20
  gknp@global:k init 10          // np, 1 to 80
  gpow@global:k = 0.5            // pow, 0 to 2
  glev@global:k init 0.1         // level, 0 to 1

  gFMratio@global:k = 1          // FMratio, 0 to 8
  gFMindex@global:k = 1          // FMindex, 0 to 100
  gFMAdd@global:k init 0         // FMAdd, -5 to 5
  gFMselect@global:k init 1      // FMselect
  gPMselect@global:k init 0      // PMselect
  gRMselect@global:k init 0      // RMselect
  gAMselect@global:k init 0      // AMselect

  gbrite@global:k init 0         // brite, -4 to 4
  goctcnt@global:k init 3        // octcnt, 2 to 10

  gPDHalfIP@global:k init 1      // PDHalfIP, 1 to 5: Cosine | Saw | Triangle | Square | User

  gPDHalfyIP@global:k init 1     // PDHalfyIP, 1 to 5: Sine | Saw | Triangle | Square | User

  gformant@global:k = 800        // formant, 50 to 10000
  gformant = portk(gformant, porttime)
  gbandwidth@global:k = 50       // bandwidth, 1 to 1000
  gbandwidth = portk(gbandwidth, porttime)
  goctdiv@global:k = 0           // octdiv, 0 to 8
  goctdiv = portk(goctdiv, porttime)
  gFRatio@global:k = 8           // FRatio, 1 to 32
  gFRatio = portk(gFRatio, porttime)
  gFormOn@global:k init 1        // FormOn
  gFOFGain@global:k = 1          // FOFGain, 0.001 to 1
  gFOFGain = portk(gFOFGain, porttime)

  gbits@global:k = 16            // bits, 0 to 16
  gbits = portk(gbits, porttime)

  gsr_hold@global:k = 1          // sr_hold, 1 to 10000
  gsr_hold = portk(gsr_hold, porttime)

  gPdclipIP@global:k init 1      // PdclipIP, 1 to 2: Sine | Phasor
  gPdclipWidth@global:k = 0      // PdclipWidth, 0 to 1
  gPdclipWidth = portk(gPdclipWidth, porttime)
  gPdclipCenter@global:k = 0     // PdclipCenter, -1 to 1
  gPdclipCenter = portk(gPdclipCenter, porttime)
  gPdclipBipolar@global:k init 2 // PdclipBipolar, 1 to 2: Unipolar | Bipolar
  gPdscale@global:k init 1       // Pdscale, 0 to 1

  gPShapeAmt@global:k = 1.00     // PShapeAmt, 0.1 to 999
  gPShapeAmt = portk(gPShapeAmt, porttime)

  gClipLimit@global:k init 1     // ClipLimit, 0.001 to 2
  gClipMethod@global:k init 1    // ClipMethod, 1 to 3: B.D.J. | Sine | Tanh
  gClipArg@global:k init 0.5     // ClipArg, 0 to 1
  gClipGain@global:k = 1         // ClipGain, 0.5 to 100
  gClipGain = portk(gClipGain, porttime)
  gClipNorm@global:k init 0      // ClipNorm

  gSWClip@global:k init 0        // SWClip, 0 to 1
  gSWSkew@global:k init 0        // SWSkew, -1 to 1
  gSWSweep@global:k init 20      // SWSweep, 4 to 500
  gSWHardSync@global:k init 0    // SWHardSync
  gSWSyncRatio@global:k init 1   // SWSyncRatio, 0.01 to 8

  if changed(gsrc) == 1 then

  endif

endin

instr 2
  cps:i = cpsmidinn(p4)
  num:i = p4

  porttime:k = linseg:k(0, 0.001, 0.05)

  // sine
  if i(gsrc) == 1 then
  sig:a = poscil:a(1, cps)

  // VCO
  elseif i(gsrc) == 2 then
  gkpw = portk(gkpw, porttime)
  wave:i = (i(gwave) - 1) * 2
  VCOharms:k init 0.5            // VCOharms, 0.01 to 0.5
  if changed(VCOharms) == 1 then
  reinit RESTART_VCO
  endif
RESTART_VCO:
  sig = vco2(0.8, cps, wave + 16, gkpw, 0, i(VCOharms))

  // gbuzz
  elseif i(gsrc) == 3 then
  gpow = portk(gpow, porttime)
  sig = gbuzz(1, cps, gknp, gklp, gpow, gcos, 0.5)

  // FM/PM/RM/AM
  elseif i(gsrc) == 4 then
  gFMratio = portk(gFMratio, porttime)
  gFMindex = portk(gFMindex, porttime)
  if gFMselect == 1 then
  aMod:a = poscil:a(gFMindex * cps, (cps + gFMAdd) * gFMratio)
  sig = poscil:a(1, cps + aMod)
  elseif gPMselect == 1 then     // PM modulation
  amod:a = poscil:a(0.5 / 3.1415927 * (cps / ((cps + gFMAdd) * gFMratio)), (cps + gFMAdd) * gFMratio, -1, 0.5)
  ptr:a = phasor:a(cps)
  sig = tablei:a(ptr + (amod * gFMindex), gsine, 1, 0, 1)
  elseif gRMselect == 1 then     // RM modulation
  sig = poscil:a(1, cps)
  amod = poscil:a(1, (cps * gFMratio) + gFMAdd)
  sig *= amod
  else                           // AM modulation
  sig = poscil:a(1, cps)
  amod = poscil:a(0.5, (cps * gFMratio) + gFMAdd)
  sig *= amod + 0.5
  endif
  // hsboscil
  elseif i(gsrc) == 5 then
  ktone:k = 0
  if changed(goctcnt) == 1 then
  reinit UPDATE
  endif
UPDATE:
  brite:k = portk(gbrite, porttime)
  sig = hsboscil(1, 0, brite, cps, gwfn, goctfn, i(goctcnt))

  // pdhalf(x)
  elseif i(gsrc) == 6 then
  PD_amount:k = 0                // PD_amount, -1 to 1
  PD_amount = portk(PD_amount, porttime)
  polarX:i = 1                   // polarX, 1 to 2: Unipolar | Bipolar
  phsr:a = phasor:a(cps)
  phsr = pdhalf(phsr, PD_amount, polarX - 1)
  maxh:i = sr / (2 * 440.0 * exp(log(2.0) * (num - 69) / 12)) // author: Istvan Varga
  kswitch:k = changed(gPDHalfIP)
  if kswitch == 1 then
  reinit PDHALF_INIT
  endif
PDHALF_INIT:
  if i(gPDHalfIP) == 1 then      // cos
  icos:i = ftgentmp(0, 0, 1024, 11, 1)
  sig = tablei:a(phsr, icos, 1)
  elseif i(gPDHalfIP) == 2 then  // saw
  saw:i = ftgentmp(0, 0, 1024, 7, 1, 1024, -1)
  sawBL:i = ftgentmp(0, 0, 1024, -30, saw, 1, maxh)
  sig = tablei:a(phsr, sawBL, 1)
  sig *= 0.8
  elseif i(gPDHalfIP) == 3 then  // tri
  tri:i = ftgentmp(0, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0)
  triBL:i = ftgentmp(0, 0, 1024, -30, tri, 1, maxh)
  sig = tablei:a(phsr, triBL, 1)
  elseif i(gPDHalfIP) == 4 then  // square
  isq:i = ftgentmp(0, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)
  sqBL:i = ftgentmp(0, 0, 1024, -30, isq, 1, maxh)
  sig = tablei:a(phsr, sqBL, 1)
  sig *= 0.8
  elseif i(gPDHalfIP) == 5 then  // user definable waveform (see instr 0)
  sig = tablei:a(phsr, guser, 1)
  endif

  // pdhalfy
  elseif i(gsrc) == 7 then
  PD_amount = 0                  // PD_amountY, -1 to 1
  PD_amount = portk(PD_amount, porttime)
  polarY:i = 1                   // polarY, 1 to 2: Unipolar | Bipolar
  phsr = phasor:a(cps)
  phsr = pdhalfy(phsr, PD_amount, polarY - 1)
  maxh = sr / (2 * 440.0 * exp(log(2.0) * (num - 69) / 12)) // author: Istvan Varga
  kswitch = changed(gPDHalfyIP)
  if kswitch == 1 then
  reinit PDHALFY_INIT
  endif
PDHALFY_INIT:
  if i(gPDHalfyIP) == 1 then     // sine
  sig = tablei:a(phsr, gsine, 1)
  elseif i(gPDHalfyIP) == 2 then // saw
  saw = ftgentmp(0, 0, 1024, 7, 1, 1024, -1)
  sawBL = ftgentmp(0, 0, 1024, -30, saw, 1, maxh)
  sig = tablei:a(phsr, sawBL, 1)
  sig *= 0.8
  elseif i(gPDHalfyIP) == 3 then // tri
  tri = ftgentmp(0, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0)
  triBL = ftgentmp(0, 0, 1024, -30, tri, 1, maxh)
  sig = tablei:a(phsr, triBL, 1)
  elseif i(gPDHalfyIP) == 4 then // square
  isq = ftgentmp(0, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)
  sqBL = ftgentmp(0, 0, 1024, -30, isq, 1, maxh)
  sig = tablei:a(phsr, sqBL, 1)
  sig *= 0.8
  elseif i(gPDHalfyIP) == 5 then // user definable waveform (see instr 0)
  sig = tablei:a(phsr, guser, 1)
  endif

  // FOF
  elseif i(gsrc) == 8 then
  formant:k = (gFormOn == 1 ? gformant : cps * gFRatio)
  // asig     fof     gkamp, kfund, kform,   gkoct,   gkband,    gkris, gkdur, gkdec, iolaps, ifna, ifnb, itotdur ;[, iphs] [, ifmode] [, iskip
  sig = fof(gFOFGain, cps, formant, goctdiv, gbandwidth, 0.003, 0.1, 0.007, 3000, gsine, gexp, 3600) // [, iphs] [, ifmode] [, iskip

  // bit depth
  elseif i(gsrc) == 9 then
  sig = poscil:a(1, cps)
  values:k = pow:k(2, gbits)     // RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
  sig = (int((sig / 0dbfs) * values)) / values // bit depth reduce audio signal

  // sample rate
  elseif i(gsrc) == 10 then
  cps = int(cps)
  sig = poscil:a(1, cps)
  sig = fold(sig, gsr_hold / cps) // gksr_hold

  // pdclip
  elseif i(gsrc) == 11 then
  kSwitch:k = changed(gPdclipBipolar, gPdclipIP) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then              // if a variable change indicator is received...
  reinit PDCLIP_INIT             // ...begin a reinitialisation pass from label 'start'
  endif                          // end of conditional branching
PDCLIP_INIT:                     // label
  if i(gPdclipIP) == 1 then
  sig = poscil:a(1, cps)
  else
  sig = phasor:a(cps)
  endif
  // CLIP THE AUDIO SIGNAL USING pdclip
  sig = pdclip(sig, gPdclipWidth, gPdclipCenter, i(gPdclipBipolar) - 1) // [, ifullscale]]
  sig *= gPdscale

  // powershape
  elseif i(gsrc) == 12 then
  sig = poscil:a(1, cps)
  fullscale:i = 0dbfs            // define fullscale amplitude value
  sig = powershape(sig, gPShapeAmt, fullscale) // create powershaped signal

  // clip
  elseif i(gsrc) == 13 then
  kSwitch = changed(gClipLimit, gClipMethod, gClipArg, gClipNorm) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then              // if a variable change indicator is received...
  reinit CLIP_INIT               // ...begin a reinitialisation pass from label 'start'
  endif                          // end of conditional branching
CLIP_INIT:                       // label
  sig = poscil:a(1, cps)
  sig = clip(sig * gClipGain, i(gClipMethod), i(gClipLimit), i(gClipArg))
  if i(gClipNorm) == 1 then      // if normalise is on...
  sig = sig * (1 / i(gClipLimit))
  endif

  // hilbert
  elseif i(gsrc) == 14 then
  hilbert_sine:k init 0          // hilbert_sine
  hilbert_cosine:k init 0        // hilbert_cosine
  sig = poscil:a(1, cps)
  CosOut:a, SineOut:a hilbert sig

  if hilbert_sine == 1 then
  sig = SineOut
  elseif hilbert_cosine == 1 then
  sig = CosOut
  endif

  // DISTORT1
  elseif i(gsrc) == 15 then
  sig = poscil:a(1, cps)
  pregain:k init 1               // pregain, 0.1 to 100
  postgain:k init 1              // postgain, 0.0001 to 3
  shape1:k init 0                // shape1, -2 to 2
  shape2:k init 0                // shape2, -2 to 2
  imode:i = 1
  sig = distort1(sig, pregain, postgain, shape1, shape2, imode)

  // grain
  elseif i(gsrc) == 16 then
  Amp:k init 0.3                 // GAmp, 0 to 1
  kPitch:k = 1                   // GPitch, 0.1 to 500
  kPitch *= cps
  Dens:k init cps
  AmpOff:k = 0
  PitchOff:k init 0              // GPitchRnd, 0 to 1000
  GDur:k init 0.01               // GDur, 0.001 to 0.5
  GFn:i = gsine
  WFn:i = gHanning
  MGDur:i = 1
  GRnd:i = 1
  sig = grain(Amp, kPitch, Dens, AmpOff, PitchOff, GDur, GFn, WFn, MGDur, GRnd)

  // polynomial
  elseif i(gsrc) == 17 then
  kC0:k init 0                   // PolyC0, -1 to 1
  kC1:k init 1                   // PolyC1, -1 to 1
  kC2:k init 0                   // PolyC2, -1 to 1
  kC3:k init 0                   // PolyC3, -1 to 1
  kC4:k init 0                   // PolyC4, -1 to 1
  kC5:k init 0                   // PolyC5, -1 to 1
  kC6:k init 0                   // PolyC6, -1 to 1
  kC7:k init 0                   // PolyC7, -1 to 1
  kC8:k init 0                   // PolyC8, -1 to 1
  kC9:k init 0                   // PolyC9, -1 to 1
  C10:k init 0                   // PolyC10, -1 to 1
  kScale:k init 1                // PolyScale, 0 to 1
  sig = poscil:a(1, cps)
  sig = polynomial(sig, kC0, kC1, kC2, kC3, kC4, kC5, kC6, kC7, kC8, kC9, C10)
  sig *= kScale

  // chebyshevpoly
  elseif i(gsrc) == 18 then

  sig = poscil:a(1, cps)
  sig = chebyshevpoly(sig * jspline:k(5, 0.3, 0.5), kC0, kC1, kC2, kC3, kC4, kC5, kC6, kC7, kC8, kC9, C10)
  sig *= kScale

  // alpass/comb
  elseif i(gsrc) == 19 then
  AlCmRTime:k init 0.3           // AlCmRTime, 0.001 to 1
  AlCmLTime:k init 0.0236        // AlCmLTime, 0.001 to 0.1
  AlpassComb:k init 1            // AlpassComb, 1 to 2: Alpass | Comb
  sig = poscil:a(1, cps)
  if AlpassComb == 1 then
  sig2:a = valpass(sig, 0.3, 0.0236, 0.1)
  else
  sig2 = vcomb(sig, 0.3, 0.0236, 0.1)
  endif
  sig = sig2
  // squinewave
  elseif i(gsrc) == 20 then
  // aA, aTrg    squinewave a(icps*gkSWSyncRatio), a(gkSWClip), a(gkSWSkew), a(0), i(gkSWSweep), 0
  // if changed:k(gkSWSweep)==1 then
  // reinit RESTART_SQUINEWAVE
  // endif
  // restart_squinewave:
  Trg:a = a(0)
  sig, syncout:a squinewave a(cps), a(gSWClip), a(gSWSkew), Trg, i(gSWSweep), 0
  // rireturn

  // dust
  elseif i(gsrc) == 21 then
  DType:k init 1                 // DType, 1 to 2: dust | dust2
  DDensity:k init 10             // DDensity, 1 to 20000
  if DType == 1 then
  sig = dust:a(1, DDensity)
  else
  sig = dust2:a(1, DDensity)
  endif

  // gausstrig
  elseif i(gsrc) == 22 then
  GDeviation:k init 0            // GDeviation, 0 to 100
  sig = gausstrig:a(1, cps, GDeviation)
  endif

  // if i(gksrc)==20 then
  // aptr    phasor    icps*gkSWSyncRatio
  // else
  ptr = phasor:a(cps)
  // endif

  phase:k init 0                 // phase, 0 to 1
  kgain:k init 1                 // gain, 0 to 1
  tablew sig * kgain, ptr + phase, gview, 1, 0, 1

  if metro(cps / 5) == 1 then

  endif

  outs (sig * glev) * 8.5, (sig * glev) * 8.5

  krelease:k = release()
  if trigger(krelease, 0.5, 0) == 1 then
  event "i", 3, 0, 0.1
  endif

  chnmix sig, "send"
endin

instr 3                          // erase table
  tablecopy gview, gblank

  turnoff
endin

instr 1000                       // launches plant popups
  launch:k init 0

  pressed:k = chnget:k("fft_Button")
  if changed(pressed) == 1 then

  endif
  launch = 1

  // (FFT display bit borrowed from Rory's example)
  aLFO:a = oscil:a(0.1, 1)
  scan:a = oscil:a(1, p4 * 0.9 + aLFO)

  sig:a = chnget:a("send")
  chnclear "send"
  period:k init 0.01             // period, 0.01 to 0.5

  kwsize:k init 5                // wsize, 1 to 8: 256 | 512 | 1024 | 2048 | 4096 | 8192 | 16384 | 32768

  maxbin:k init 2                // maxbin, 1 to 6: Win/2 | Win/4 | Win/8 | Win/16 | Win/32 | Win/64

  minbin:k init 0                // minbin, 0 to 511
  FFTThreshold:k init 0          // FFTThreshold
  FFTGain:k init 10              // FFTGain, 1 to 100
  if changed(period, kwsize, maxbin, minbin) == 1 then
  reinit RESTART_DISPLAY
  endif
RESTART_DISPLAY:
  iwsize:i = giwsizes[i(kwsize) - 1]
  sig *= FFTGain
  if rms:k(sig) > 0.01 || FFTThreshold == 0 then

  endif
  rireturn

  // allows users to toggle the type of display
  displayType:k init 1           // displayType, 1 to 2: Spectrogram | Spectroscope
  if changed:k(displayType) == 1 then
  if displayType == 1 then
  chnset "displayType(\"spectrogram\")", "fft"
  else
  chnset "displayType(\"spectroscope\")", "fft"
  endif
  endif

endin
</CsInstruments>
<CsScore>
i 1    0 40
i 1000 0 40  // launch pop-up / fft display
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
