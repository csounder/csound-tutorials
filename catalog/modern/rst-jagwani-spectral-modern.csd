<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-jagwani-spectral-modern.csd: Spectral Effects
// Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

gih@global:i = 0
gkt@global:k init 0
grandrate@global:k init 0

giFFTVals@global:i[] = fillarray:i(128, 256, 512, 1024, 2048)

instr 1

  FFTChoice:k init 5  // FFT choice, 1 to 5: 128 | 256 | 512 | 1024 | 2048
  kFFTSize:k = giFFTVals[FFTChoice - 1]
  kFFTSize init 1024

  test:k = chnget:k("test")

  kgain:k init 0.7    // Gain, 0 to 1
  buflen:i = chnget:i("BufferLength")
  grandrate init 0    // Random rate, 0 to 10
  FFTindex:k = chnget:k("FFTindex")
  mix:k init 1        // Mix, 0 to 1
  kscale:k init 1     // Pitch shift, 0 to 4
  speed:k init 1      // Speed, 0 to 4
  feedback:k init 0   // Feedback, 0 to 1.5
  PhOffsetL:k init 0  // Offset L, 0 to 1
  PhOffsetR:k init 0.1 // Offset R, 0 to 1
  trig:k init 0       // Freeze
  freezerate:k init 1 // Freeze rate, 0 to 5
  delayL:k init 0     // Delay: L, 0 to 5
  kdelayR:k init 0    // Delay: R, 0 to 5
  min1:k init 125     // Set 1: Minimum frequency, 40 to 20000
  max1:k init 1000    // Set 1: Maximum frequency, 40 to 20000
  min2:k init 1000    // Set 2: Minimum frequency, 40 to 20000
  max2:k init 4000    // Set 2: Maximum frequency, 40 to 20000
  min3:k init 4000    // Set 3: Minimum frequency, 40 to 20000
  max3:k init 10000   // Set 3: Maximum frequency, 40 to 20000
  preset:k = chnget:k("Preset")
  blurtime:k init 0   // Blur time, 0 to 1.3
  minL:k init 100     // Minimum L, 40 to 20000
  minR:k init 100     // Minimum R, 40 to 20000
  maxL:k init 20000   // Maximum L, 40 to 20000
  maxR:k init 20000   // Maximum R, 40 to 20000
  BPM:k = chnget:k("HOST_BPM")
  BPM init 120
  btime:k = 60 / BPM
  timvalL:k init 1    // LFO time value, 1 to 6: 1/32 | 1/16 | 1/8 | 1/4 | 1/2 | 1
  sync:k init 0       // Sync

  if (timvalL == 1) then
  valL:k = btime / 8
  elseif (timvalL == 2) then
  valL = btime / 4
  elseif (timvalL == 3) then
  valL = btime / 2
  elseif (timvalL == 4) then
  valL = btime
  elseif (timvalL == 5) then
  valL = btime * 2
  elseif (timvalL == 6) then
  valL = btime * 4
  endif

  buflen = 4
  aFB:a init 0
  PhOffsetL init 0
  PhOffsetR init 0

  live1:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  live2:a = live1
  live:a = live1 + live2

  ain:a = live * 0.5

  if changed:k(kFFTSize, preset) == 1 then
  reinit RESTART
  endif
RESTART:
  iFFTSize:i = i(kFFTSize)

  fsig:f = pvsanal(ain + aFB, iFFTSize, iFFTSize / 4, iFFTSize, 1)
  gih, gkt pvsbuffer fsig, buflen
  kh:k init gih

  if (sync == 1) then
  LFOfreezerate:k = 1 / valL
  elseif (sync == 0) then
  LFOfreezerate = freezerate
  endif

  gate:k = lfo:k(1, LFOfreezerate, 3)
  iphasor:i = ftgen(0, 0, 65536, 7, 0, 65536, 1) // Phasor pointer from Mccurdy

  areadL:a = osciliktp(speed / buflen, iphasor, PhOffsetL)
  kreadL:k = downsamp(areadL)
  kreadL = kreadL * buflen

  fzL:k = samphold:k(kreadL, gate)

  if (trig == 1) then
  pointL:k = fzL
  elseif (trig == 0) then
  pointL = kreadL
  endif

  fbufL:f = pvsbufread(pointL - delayL, kh)
  fbpl:f = pvsbandp(fbufL, minL, minL + 150, maxL, maxL - 150)
  fscaleL:f = pvscale(fbpl, kscale)
  fblurL:f = pvsblur(fscaleL, blurtime, 1)
  resynL:a = pvsynth(fblurL)

  areadR:a = osciliktp(speed / buflen, iphasor, PhOffsetR)
  kreadR:k = downsamp(areadR)
  kreadR = kreadR * buflen

  fzR:k = samphold:k(kreadR, gate)

  if (trig == 1) then
  pointR:k = fzR
  elseif (trig == 0) then
  pointR = kreadR
  endif

  fbufR:f = pvsbufread(pointR - kdelayR, kh)
  fbpr:f = pvsbandp(fbufR, minR, minR + 150, maxR, maxR - 150)
  fscaleR:f = pvscale(fbpr, kscale)
  fblurR:f = pvsblur(fscaleR, blurtime, 1)
  resynR:a = pvsynth(fblurR)

  FBL:a = dcblock2(resynL * feedback)
  FBR:a = dcblock2(resynR * feedback)

  aFB = FBL + FBR

  resynL = dcblock2(resynL)
  resynR = dcblock2(resynR)

  mixL:a = ntrpol:a(ain, resynL, mix)
  mixR:a = ntrpol:a(ain, resynR, mix)

  gainb1:k init 0     // Set 1: Gain, 0 to 1
  idelay1:i = 0       // Set 1: Offset, 0 to 10
  idelay1 = 0
  randdelay1:k = randi:k(2.0, grandrate, 0.5, 0, idelay1)
  fband1:f = pvsbufread(gkt * randdelay1 + (idelay1 * 1000), kh)
  fbpband1:f = pvsbandp(fband1, min1, min1 + 150, max1, max1 - 150)
  band1:a = pvsynth(fbpband1)

  gainb2:k init 0     // Set 2: Gain, 0 to 1
  delay2:i = 0        // Set 2: Offset, 0 to 10
  delay2 = 0
  randdelay2:k = randi:k(2.0, grandrate, 0.5, 0, delay2)
  fband2:f = pvsbufread(gkt * randdelay2 + (delay2 * 1000), kh, i(min2), i(max2))
  fbpband2:f = pvsbandp(fband2, min2, min2 + 150, max2, max2 - 150)
  band2:a = pvsynth(fbpband2)

  gainb3:k init 0     // Set 3: Gain, 0 to 1
  delay3:i = 0        // Set 3: Offset, 0 to 10
  delay3 = 0
  randdelay3:k = randi:k(2.0, grandrate, 0.5, 0, delay3)
  fband3:f = pvsbufread(gkt * randdelay3 + (delay3 * 1000), kh)
  fbpband3:f = pvsbandp(fband3, min3, min3 + 150, max3, max3 - 150)
  band3:a = pvsynth(fbpband3)

  outl:a = sum:a(band1 * gainb1, band2 * gainb2, band3 * gainb3, mixL * kgain)
  outr:a = sum:a(band1 * gainb1, band2 * gainb2, band3 * gainb3, mixR * kgain)

  clipl:a = clip(outl, 0, 1)
  clipr:a = clip(outr, 0, 1)

  outs clipl, clipr

endin
</CsInstruments>
<CsScore>
// starts instrument 1 and runs it for a week
i 1 0 36
</CsScore>
</CsoundSynthesizer>
