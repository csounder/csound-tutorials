<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-reverb2-modern.csd: Reverb from Panning Taps
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// panning tap based stereo reverb : mono input only

ggain@global:i = 1
gpiotwo@global:i = 1.571

gil1@global:i = sin(0)
gil2@global:i = sin((1 / 5) * gpiotwo)
gil3@global:i = sin((2 / 5) * gpiotwo)
gil4@global:i = sin((3 / 5) * gpiotwo)
gil5@global:i = sin((4 / 5) * gpiotwo)
gil6@global:i = sin((1) * gpiotwo)
gir1@global:i = cos(0)
gir2@global:i = cos((1 / 5) * gpiotwo)
gir3@global:i = cos((2 / 5) * gpiotwo)
gir4@global:i = cos((3 / 5) * gpiotwo)
gir5@global:i = cos((4 / 5) * gpiotwo)
gir6@global:i = cos((1) * gpiotwo)

instr 1

  orig:i = p7
  rev:i = 1 - orig
  rawsig:a = soundin("dl_break1.aif", p5)
  rawsig = rawsig * p6 * ggain
  line1:a delayr 1.2
  tap1:a = deltap(0.1)
  tap2:a = deltap(0.3)
  tap3:a = deltap(0.5)
  tap4:a = deltap(0.4)
  tap5:a = deltap(0.2)
  delayw rawsig
  env1:k = randi:k(0.49, 3, 0.666)
  env2:k = randi:k(0.49, 3.1, 0.555)
  env3:k = randi:k(0.49, 3.2, 0.444)
  env4:k = randi:k(0.49, 3.3, 0.333)
  env5:k = randi:k(0.49, 3.4, 0.222)
  env1 = env1 + 0.5
  env2 = env2 + 0.5
  env3 = env3 + 0.5
  env4 = env4 + 0.5
  env5 = env5 + 0.5
  tap1 = tap1 * env1
  tap2 = tap2 * env1
  tap3 = tap3 * env1
  tap4 = tap4 * env1
  tap5 = tap5 * env1
  left:a = (tap1 * gil1) + (tap2 * gil2) + (tap3 * gil3) + (tap4 * gil4) + (tap5 * gil5)
  right:a = (tap1 * gir1) + (tap2 * gir2) + (tap3 * gir3) + (tap4 * gir4) + (tap5 * gir5)
  leftout:a = (left * rev) + (rawsig * orig)
  rightout:a = (right * rev) + (rawsig * orig)
  outs (leftout) * 0.8, (rightout) * 0.8
endin

instr 100
endin
</CsInstruments>
<CsScore>
// 0 dur file skip gain iorig

i 1 0 7 5 0 1. .5
s
i 1 0 7 5 0 1. .1
s
i 1 0 7 5 0 1. .9
</CsScore>
</CsoundSynthesizer>
