<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lava-lamp-modern.csd: Sonic Lava Lamp
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2012)

gsine@global:i = ftgen(0, 0, 4096, 10, 1)  // sine wave
gSawUp@global:i = ftgen(0, 0, 4096, -7, -1, 4096, 1)
gTri@global:i = ftgen(0, 0, 4096, -7, -1, 2048, 1, 2048, -1)
gSawDn@global:i = ftgen(0, 0, 4096, -7, 1, 4096, -1)
giSq@global:i = ftgen(0, 0, 4096, -7, 1, 2048, 1, 0, -1, 2048, -1)
gMorfTab@global:i = ftgen(0, 0, 4096, -7, 1, 2048, 1, 0, -1, 2048, -1)
gTabs4Morf@global:i = ftgen(0, 0, 8, -2, giSq, gSawUp, gTri, gSawDn, giSq, giSq, giSq, giSq)
gAmpCurve@global:i = ftgen(0, 0, 16, -16, 1, 6, 0, 1, 5, -4, 0.2, 5, 0, 0.2)
gEnv@global:i = ftgen(0, 0, 4096, 20, 3, 1) // 9, 0.5, 1, 0

opcode PingPongDelay(inL:a, inR:a, ktime:k, feedback:k):(a, a)
  atime:a = interp(ktime)                  // interpolated a-rate version of delay time
  L_OS:a = vdelay(inL, (atime * 1000) / 2, (10 * 1000) / 2) // delayed offset of left channel (first 'ping')
  // left channel
  buf:a delayr 10                          // establish delay buffer
  DelL:a = deltapi(atime)                  // tap buffer
  delayw L_OS + (DelL * feedback)          // write input audio into buffer
  // right channel
  buf delayr 10                            // establish delay buffer
  DelR:a = deltapi(atime)                  // tap buffer
  delayw inR + (DelR * feedback)           // write input audio into buffer
  xout DelL + L_OS, DelR
endop

instr InitialiseXYpads
  // xypads output zeroes until they are moved (regardless of any initialisation done within the widget)
  // a workaround is to initialise the xypad using chnset within an instrument
  // here I have used a macro so cut down on code repetition

  val:k = 0.01
  chnset val, "LFOspeed"
  val = 8
  chnset val, "LFO_OS"
  val = 0.7
  chnset val, "LFOshape"
  val = 2
  chnset val, "LFOdepth"
  val = 0.5
  chnset val, "pan"
  val = 0.8
  chnset val, "amp"
  val = 0.5
  chnset val, "DelTim"
  val = 0.5
  chnset val, "DelSnd"
endin

instr 1
  LFOspeed:k = 0                           // LFO speed
  LFO_OS:k = 0                             // LFO offset
  LFOshape:k = 0                           // LFO shape
  LFOdepth:k = 0                           // LFO depth
  kamp:k = 0                               // Amplitude
  kpan:k = 0                               // Pan
  DelTim:k = 0                             // Delay time
  DelSnd:k = 0                             // Delay sound

  LFOspeed = expcurve(LFOspeed, 6)
  LFOspeed = scale(LFOspeed, 40, 0.01)
  DelTim = expcurve(DelTim, 6)
  DelTim = scale(DelTim, 0.5, 0.01)

  porttime:k = linseg:k(0, 0.01, 0.03)
  DelSnd = portk(DelSnd, porttime * 3)
  LFOdepth = portk(LFOdepth, porttime)
  LFO_OS = portk(LFO_OS, porttime)
  LFOshape = portk(LFOshape, porttime)
  kamp = portk(kamp, porttime)
  kamp = expcurve(kamp, 2)
  kpan = portk(kpan, porttime)
  ftmorf LFOshape * 5, gTabs4Morf, gMorfTab
  octLFO:a = oscili:a(LFOdepth, LFOspeed, gMorfTab)
  aoct:a = octLFO + LFO_OS
  koct:k = downsamp(aoct)
  AmpCurve:k = tablei:k(koct, gAmpCurve)
  cps:k = cpsoct(koct)
  aamp:a = interp(AmpCurve / 3)
  sig:a = oscili:a(aamp, cps, gsine)       // audio oscillator
  env:a = oscili:a(1, LFOspeed, gEnv)
  EnvXFade:k = jspline:k(1, 0.2, 0.6)
  EnvXFade = limit:k(EnvXFade, 0, 1)
  sig = ntrpol:a(sig * env, sig, EnvXFade)

  aL:a, aR:a pan2 sig, kpan
  RvbL:a, RvbR:a reverbsc aL, aR, 0.8, 4000
  aL = sum:a((aL * kamp), (RvbL * 0.1))
  aR = sum:a((aR * kamp), (RvbR * 0.1))
  DelTim = portk(DelTim, porttime * 10)
  DlyL:a, DlyR:a PingPongDelay aL * DelSnd, aR * DelSnd, 2 * DelTim, 0.6
  aL = sum:a(aL, (DlyL * 0.5))
  aR = sum:a(aR, (DlyR * 0.5))

  outs aL * 16, aR * 16
endin
</CsInstruments>
<CsScore>
i "InitialiseXYpads" 0.1 0.01
i 1                  0.2 39.8
</CsScore>
</CsoundSynthesizer>
