<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-shimmer-modern.csd: LiveFX 3: Shimmer Reverb
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gShimmerL@global:a init 0
gShimmerR@global:a init 0

instr LiveFX1
  ShimmerLvl:k init 0.95  // Shimmer reverb, 0 to 1
  InputGainKnob:k init 1  // Input gain, 0 to 1

  // audio input
  aL:a = diskin2:a("sing.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  InputGain:k = InputGainKnob

  aL = aL * InputGain
  aR = aR * InputGain

  vincr gShimmerL, aL * ShimmerLvl
  vincr gShimmerR, aR * ShimmerLvl

endin

instr Shimmer             // from Steven Yi
  ShimmerMod:k init 0.95  // Shimmer change, 0.6 to 0.995
  DryWetKnob:k init 0.93  // Dry/wet, 0 to 1

  denorm gShimmerL, gShimmerR

  aL:a = gShimmerL
  aR:a = gShimmerR

  // pre-delay
  aL = vdelay3(aL, 100, 100)
  aR = vdelay3(aR, 100, 100)

  fbl:a init 0
  fbr:a init 0
  ifblvl:i = 0.45

  aL = aL + (fbl * ifblvl)
  aR = aR + (fbr * ifblvl)

  // important, or signal bias grows rapidly
  aL = dcblock2(aL)
  aR = dcblock2(aR)

  aL = tanh(aL)
  aR = tanh(aR)

  kFBlvl:k = ShimmerMod
  aL, aR reverbsc aL, aR, 0.98 * kFBlvl, 16000

  ratio:i = 1.5
  deltime:i = 100

  fftsize:i = 2048
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1          // von-Hann window

  fftin:f = pvsanal(aL, fftsize, overlap, winsize, winshape)
  fftscale:f = pvscale(fftin, ratio, 0, 1)
  transL:a = pvsynth(fftscale)

  fftin2:f = pvsanal(aR, fftsize, overlap, winsize, winshape)
  fftscale2:f = pvscale(fftin2, ratio, 0, 1)
  transR:a = pvsynth(fftscale2)

  // ; delay the feedback to let it build up over time
  fbl = vdelay3(transL, deltime, deltime)
  fbr = vdelay3(transR, deltime, deltime)

  DryWet:k = DryWetKnob

  mixL:a = ntrpol:a(gShimmerL, aL, DryWet)
  mixR:a = ntrpol:a(gShimmerR, aR, DryWet)

  outs mixL * 0.73, mixR * 0.73

  clear gShimmerL, gShimmerR

endin
</CsInstruments>
<CsScore>
i "LiveFX1" 0 24
i "Shimmer" 0 24
e
</CsScore>
</CsoundSynthesizer>
