<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ambillage-bells2-modern.csd: Ambillage: Bells, Many
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab10@global:i = ftgen(10, 0, 8, -2, 10.04, 10.06, 10.09, 10.01, 10.07, 0, 0, 0)
Tab11@global:i = ftgen(11, 0, 8, -2, 10.07, 10.08, 10.04, 10.02, 10.06, 0, 0, 0)
Tab12@global:i = ftgen(12, 0, 8, -2, 10.02, 10.01, 10.11, 10.05, 10.03, 0, 0, 0)

// a modification and simplification of Steven Yi's 'cyclic bells'

chn_a "reverbsendl", 3
chn_a "reverbsendr", 3

seed 0

g_hit_probability@global:i = 0.65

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
  schedulek 41, 0, 8, 1, 1 // gkMute
  schedulek "exit", 8.1, 0
  kgoto ee
  endif

  if (key == 120) then  // ascii 120 'x'
  cnt += 1
  schedulek 1, 0, 5.0, 11, 0.1
  schedulek "exit", 5.01, 0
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
  // else
  // gkLevelc = kLevel
  endif
endin

instr 99, exit
  event_i "e", 0        // exitnow
endin

instr 1                 // event generator
  TableNum:i = p4
  BaseAmp:i = p5
  kcount:k init 5 * kr
  dur:k init 4 * kr
  Hit:k init 0
  Index:k init 0
  if (kcount < dur) kgoto counterup
  Hit = rnd31:k(0.5, 0)
  Hit = Hit + 0.5
  if (Hit > g_hit_probability) kgoto nohit
  pch1:k = table:k(0, TableNum)
  pch2:k = table:k(Index, TableNum)
  event "i", 2, 0, 10, pch1, pch1
  event "i", 2, 0, 10, pch2, pch2
  dur = (Hit * 3) + 3
  dur = dur * kr
nohit:
  Index = Index + 1
  if (Index < 5) kgoto noZeroing
  Index = 0
noZeroing:
  kcount = 0
counterup:
  kcount = kcount + 1
endin

instr 2                 // bell
  pch1:i = cpspch(p4)
  pch2:i = cpspch(p5)
  pch:k = line:k((pch1 + rnd(400)) * i(gBase), p3, (pch2 + rnd(200)) * i(gBase))
  pch = pch * rnd(1.45)
  amp:i = 0.01 + rnd(0.04)
  kc1:k = 3 + rnd(8)
  kc2:k = 2 + rnd(6)
  vdepth:k = 0.3 * rnd(0.3)
  vrate:k = 3.3 * rnd(3)
  sig:a = fmbell(amp, pch, kc1, kc2, vdepth, vrate)
  kpan:k = rspline:k(-1, 1, 0.5, 4)
  aL:a, aR:a pan2 sig, kpan
  outs (aL * gGain * gLevel) * 14, (aR * gGain * gLevel) * 14

  chnmix aL * 0.5 * rnd(0.2), "reverbsendl"
  chnmix aR * 0.5 * rnd(0.15), "reverbsendr"

  gkfb@global:k = rnd(0.02)
  gkcf@global:k = rnd(2000)
endin

instr 3
  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  denorm revl, revr
  kfb:k init 0.97
  kcf:k init 8000
  al:a, ar:a reverbsc revl, revr, kfb + gkfb, kcf + gkcf
  outs al * 14, ar * 14
  chnclear "reverbsendl", "reverbsendr"
endin
</CsInstruments>
<CsScore>
i 1         0.00 36 10 .1
i 1         0.23 36 11 .1
i 1         0.49 36 12 .1
i 1         0.79 36 12 .1
i 3         0.00 36
i "control" 0    36
</CsScore>
</CsoundSynthesizer>
