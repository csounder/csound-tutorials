<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-dust-modern.csd: Ambillage: Dust
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDelL@global:a init 0
gDelR@global:a init 0

gRvbL@global:a init 0
gRvbR@global:a init 0

gBase@global:k init 65.84065

gGain@global:k init 0.1
gBase init 1
gLevel@global:k init 1
gMute@global:k init 0

instr 9, control

  kk:k init 0
  cnt:k init 0
  key:k init 0

  if kk == 1 goto new
  key, Press:k sense
  if changed(Press) != 1 goto ee
  if (Press != 1) goto ee

new:

  if (key == 93) then   // ascii 93 ']'
  if gGain < 3 then
  gGain *= 1.2
  endif
  kgoto ee
  endif
  if (key == 91) then   // ascii 91 '['
  gGain /= 1.2
  kgoto ee
  endif

  if (key == 117) then  // ascii 117 'u' ;; transpose UP
  if gBase < (10000) then
  gBase *= (16 / 15)
  endif
  kgoto ee
  endif
  if (key == 121) then  // ascii 121 'y' ;; transpose DOWN
  if gBase < (18) then
  gBase /= (16 / 15)
  endif
  kgoto ee
  endif

  if (key == 113) then  // ascii 113 'q'
  gMute = (gMute == 0) ? 1 : 0
  schedulek 41, 0, 8, 1, gMute
  cnt += 1
  kgoto ee
  endif

  if (key == 122) then  // ascii 122 'z'
  cnt += 1
  schedulek 41, 0, 1, 1, 1 // gkMute
  schedulek 50, 0, 1, 1, 1
  schedulek 60, 0, 1, 1, 1
  schedulek "exit", 8.1, 0
  kgoto ee
  endif

  if (key == 120) then  // ascii 120 'x'
  cnt += 1
  schedulek 1, 0, 3.0, 11, 0.1
  schedulek "exit", 3.01, 0
  kgoto ee
  endif

ee:

endin

instr 41, fader
  // ; kLevel init 1
  // ; p3 = duration of fade
  // ; p4 = who to fade
  // ; p5 = fade/unfade
  Level:k = linseg:k(p5, p3, (p5 == 0) ? 1 : 0)
  kk:k = lastcycle()
  if kk == 1 then
  Level = (p5 == 0) ? 1 : 0
  endif
  if p4 == 1 then
  gLevel = Level
  endif
endin

instr 99, exit
  event_i "e", 0        // exitnow
endin

instr Dust
  iGain:i = 0.34
  dens:k = rspline:k(0.3, 11, 0.1, 4)
  sig:a = dust2:a(iGain, dens * gBase)

  fco:k = rspline:k(200, 5000, 0.1, 2)
  res:k = rspline:k(0, 0.58, 0.2, 12)
  dist:k = rspline:k(0, 2, 0.2, 2)
  sig = lpf18(sig, 100 + fco, 0 + res, 0 + dist)

  kpan:k = rspline:k(-1, 1, 0.1, 6)
  gainL:k = rspline:k(0, 2.3, 0.001, 0.12)
  gainR:k = rspline:k(0, 2.7, 0.002, 0.13)
  aL:a = sig * kpan * gainL
  aR:a = sig * (1 - kpan) * gainR

  aL = aL * gGain * gLevel
  aR = aR * gGain * gLevel

  outs aL * 7.9, aR * 7.9

  DelL:k = rspline:k(0.1, 0.35, 0.3, 1)
  DelR:k = rspline:k(0.1, 0.34, 0.4, 2)
  gDelL += aL * DelL
  gDelR += aR * DelR

  VerbL:k = rspline:k(0.1, 0.43, 0.1, 3)
  VerbR:k = rspline:k(0.1, 0.45, 0.2, 4)
  gRvbL += aL * VerbL
  gRvbR += aR * VerbR

endin

instr Delay             // Based on Scott Daughtry's Ghost Bell Delay
  TimeL:i = 0.6
  TimeR:i = 0.7
  denorm gDelL, gDelR
  DelL:a = multitap(gDelL, TimeL, 0.95, TimeL * 3, 0.70, TimeL * 5, 0.43, TimeL * 7, 0.15)
  DelR:a = multitap(gDelR, TimeR, 0.83, TimeR * 4, 0.57, TimeR * 6, 0.31, TimeR * 8, 0.05)
  outs DelL * 7.9, DelR * 7.9
  clear gDelL, gDelR
endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.984, 18000
  outs aL * 7.9, aR * 7.9
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Dust"    0 36
i "Delay"   0 36
i "Reverb"  0 36
i "control" 0 36
e
</CsScore>
</CsoundSynthesizer>
