<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-shimmer-modern.csd: Shimmer Reverb
// Steven Yi. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1999        // the end
  event_i "e", 0, 36
endin

instr ShimmerReverb
  ain:a = diskin2:a("fox.wav", 1, 0, 1)
  al:a = ain
  ar:a = ain

  // pre-delay
  al = vdelay3(al, 100, 100)
  ar = vdelay3(ar, 100, 100)

  fbl:a init 0
  fbr:a init 0
  fblvl:i = 0.45

  al = al + (fbl * fblvl)
  ar = ar + (fbr * fblvl)

  // important, or signal bias grows rapidly
  al = dcblock2(al)
  ar = dcblock2(ar)

  al = tanh(al)
  ar = tanh(ar)

  al, ar reverbsc al, ar, 0.95, 16000

  ratio:i = 1.5
  deltime:i = 100

  fftsize:i = 2048
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window

  fftin:f = pvsanal(al, fftsize, overlap, winsize, winshape)
  fftscale:f = pvscale(fftin, ratio, 0, 1)
  transL:a = pvsynth(fftscale)

  fftin2:f = pvsanal(ar, fftsize, overlap, winsize, winshape)
  fftscale2:f = pvscale(fftin2, ratio, 0, 1)
  transR:a = pvsynth(fftscale2)

  // ; delay the feedback to let it build up over time
  fbl = vdelay3(transL, deltime, deltime)
  fbr = vdelay3(transR, deltime, deltime)

  outs al * 0.74, ar * 0.74

endin

schedule("ShimmerReverb", 0, -1)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
