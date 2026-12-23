<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 141-modern.csd - Amplitude Modulation LFO Panner
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Attack1@global:i    = ftgen(9, 0, 513, 5, .001, 128, .8, 128, .6, 256, 1)
Pulse@global:i      = ftgen(17, 0, 513, 7, 0, 10, 1, 246, 1, 10, 0, 246, 0)

reverbBus@global:a = init(0)

instr 141
  amp:i       = ampdbfs(p4)
  freq:i      = cpspch(p5)
  wave:i      = p6
  attack:i    = p7
  release:i   = p8
  attackTab:i = p9
  modDepth:i  = p10
  modRate:i   = p11
  modTab:i    = p12
  panRate:i   = p13
  revSend:i   = p14

  env:k     = envlpx(amp, attack, p3, release, attackTab, 0.7, 0.01)
  tremolo:k = poscil(modDepth, modRate, modTab)
  sig:a     = poscil(tremolo * env, freq, wave)

  pan:a = poscil(0.5, panRate) + 0.5   // the bipolar sine becomes unipolar
  out(sig * pan, sig * (1 - pan))
  reverbBus += sig * revSend
endin

instr 199                             // global reverb
  revTime:i = p4
  highCut:i = p5

  outall(nreverb(reverbBus, revTime, highCut))
  reverbBus = 0
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  rvbtim  hfroll
i 199  0     18   2       .8

//ins  strt  dur  dBFS  frq   wave  atk  rel  atkfn  modpth  modfrq  modfn  panfrq  rvbsnd
i 141  0     6    -10   8.09  2     .01  .01  9      1       4       17     1       .3
i 141  6     6    -20   7.09  2     .01  .01  9      1       8       17     .5      .2
i 141  12    6    -20   7.09  2     .01  .01  9      1       12      17     .25     .1

</CsScore>
</CsoundSynthesizer>
