<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-delay-verb-modern.csd: LiveFX 13: Reverb into a Feedback Delay
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
ga2@global:a init 0

instr Input
  InputGain:k init 1     // Input gain, 0 to 1
  DelayLvl:k init 0.9    // Delay: Delay, 0 to 1

  // audio input
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // in place of the live input
  aR:a = aL

  aL = aL * InputGain
  aR = aR * InputGain

  fbL:a = aL * InputGain
  fbR:a = aR * InputGain

  ga1 += fbL * DelayLvl
  ga2 += fbR * DelayLvl

endin

instr FBReverbMixer      // after Steven Yi
  DryWet:k init 0.96     // Dry/wet, 0 to 1
  DelayLvl:k init 0.9    // Delay: Delay, 0 to 1
  DelayTimeL:k init 600  // Delay: Time left, 200 to 3000
  DelayFbL:k init 0.9    // Delay: Feedback left, 0.5 to 0.99
  DelayTimeR:k init 700  // Delay: Time right, 200 to 3000
  DelayFbR:k init 0.9    // Delay: Feedback right, 0.5 to 0.99
  VerbLvl:k init 0.95    // Reverb: Reverb, 0 to 1
  VerbSize:k init 0.9    // Reverb: Size, 0.2 to 1
  VerbDamp:k init 10000  // Reverb: Damp, 100 to 12000
  denorm ga1, ga2

  fb0:a init 0
  fb1:a init 0

  trigLa:k = changed(DelayFbL)
  if trigLa=1 then
  fb_amtL:k = DelayFbL   // feedback amount
  reinit UPDATE
  endif

  trigLb:k = changed(DelayTimeL)
  if trigLb=1 then
  fb_durL:k = DelayTimeL // time in ms
  reinit UPDATE
  endif

  trigRa:k = changed(DelayFbR)
  if trigRa=1 then
  fb_amtR:k = DelayFbR   // feedback amount
  reinit UPDATE
  endif

  trigRb:k = changed(DelayTimeR)
  if trigRb=1 then
  fb_durR:k = DelayTimeR // time in ms
  reinit UPDATE
  endif

  // ; dry and reverb send signals
  al:a, ar:a reverbsc ga1 * VerbLvl, ga2 * VerbLvl, VerbSize, VerbDamp

  a1:a = tanh(al)
  a2:a = tanh(ar)

  a1 += fb0
  a2 += fb1

  fb_amtL = DelayFbL     // feedback amount
  fb_durL = DelayTimeL   // time in ms
  fb_durL = portk(fb_durL, 0.5)
  fb_amtR = DelayFbR     // feedback amount
  fb_durR = DelayTimeR   // time in ms
  fb_durR = portk(fb_durR, 0.5)

  fb0 = vdelay(a1 * fb_amtL, fb_durL, 10000)
  fb1 = vdelay(a2 * fb_amtR, fb_durR, 10000)

UPDATE:
  a1 *= DelayLvl
  a2 *= DelayLvl

  a1 = clip(a1, 1, 0.99)
  a2 = clip(a2, 1, 0.99)

  mixL:a = ntrpol:a(ga1, a1, DryWet)
  mixR:a = ntrpol:a(ga2, a2, DryWet)

  outs mixL * 0.88, mixR * 0.88

  clear ga1, ga2
endin
</CsInstruments>
<CsScore>
i "Input"         0 24
i "FBReverbMixer" 0 24
e
</CsScore>
</CsoundSynthesizer>
