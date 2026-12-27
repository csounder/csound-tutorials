<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-snare-machine-modern.csd: mta-snare-machine
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gTrig@global:k init 1                  // Trig all
gDur@global:k init 1000                // Master duration, 1 to 2000
gStop@global:k init 0                  // Stop all
gRate@global:k init 1                  // Master rate, 0.9 to 1.7
gTrans1@global:k init 0.2              // Transpose 1, 0.0001 to 1
gVol@global:k init 0.7                 // Master volume, 0 to 1
gVol1@global:k init 2                  // Volume 1, 0 to 3
gVerb@global:k init 0.5                // Master reverb, 0 to 0.6
gTrans2@global:k init 0.1              // Transpose 2, 0.0001 to 1
gVol2@global:k init 2.5                // Volume 2, 0 to 3
gTrans3@global:k init 0.1              // Transpose 3, 0.001 to 3
gVol3@global:k init 3.6                // Volume 3, 0 to 4
gTrans4@global:k init 0.3              // Transpose 4, 0.001 to 4
gVol4@global:k init 3.9                // Volume 4, 0 to 5
gTrans5@global:k init 1                // Transpose 5, 0.01 to 7
gVol5@global:k init 4.6                // Volume 5, 0 to 6
chn_a "reverbsendl", 3
chn_a "reverbsendr", 3

seed 0

instr Trigger
  TrigAll:k = gTrig
  if changed(TrigAll) == 1 then
  event "i", 111, 0.0, i(gDur)
  endif
endin

instr Stop
  StopAll:k = gStop
  if changed(StopAll) == 1 then
  turnoff2 111, 0.0, 0
  turnoff2 116, 0.0, 0
  turnoff2 117, 0.0, 0
  turnoff2 118, 0.0, 0
  turnoff2 119, 0.0, 0
  turnoff2 120, 0.0, 0
  endif
endin

instr 111                              // trigger drum hits
  rate:k init 333
  ktrigger:k = metrobpm(rate * gRate)  // rate of drum strikes
  drum:k = random:k(116, 120.999)      // randomly choose drum to strike
  schedkwhen ktrigger, 0, 0, drum, 0, 0.1 // strike a drum
endin

instr 116                              // drum 1
  p3 = 0.01                            // duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.2), 0.001) // amplitude envelope - percussive decay
  sig:a = noise(env + rnd(0.2), 0)     // create sound
  sig = buthp(sig, (1000 + rnd(5000)) * gTrans1) // highpass filter sound
  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig, kpan
  aL = aL * gVol * gVol1
  aR = aR * gVol * gVol1
  outs aL, aR
  chnmix aL * rnd(0.52) * gVerb, "reverbsendl"
  chnmix aR * rnd(0.41) * gVerb, "reverbsendr"
endin

instr 117                              // drum 2
  p3 = 0.3                             // duration for this sound
  env:a = expon:a(0.1 + rnd(0.3), p3 + rnd(0.5), 0.001) // amplitude envelope - percussive decay
  sig:a = noise(env, 0)                // create sound
  sig = buthp(sig, (2000 + rnd(3000)) * gTrans2) // highpass filter sound
  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig, kpan
  aL = aL * gVol * gVol2
  aR = aR * gVol * gVol2
  outs aL, aR
  chnmix aL * rnd(0.62) * gVerb, "reverbsendl"
  chnmix aR * rnd(0.41) * gVerb, "reverbsendr"
endin

instr 118                              // drum 3
  p3 = 0.6                             // duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.5), 3000 + rnd(7000), 0.1 + rnd(0.5), 0, 10 + rnd(20) * i(gTrans3), 50 + rnd(100) * i(gTrans3), 80 + rnd(100) * i(gTrans3))
  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig, kpan
  aL = aL * gVol * gVol3
  aR = aR * gVol * gVol3
  outs aL, aR
  chnmix aL * rnd(0.22) * gVerb, "reverbsendl"
  chnmix aR * rnd(0.31) * gVerb, "reverbsendr"
endin

instr 119                              // drum 4
  p3 = 0.7                             // duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.4), 2000 + rnd(6000), 0.1 + rnd(0.5), 0, 40 + rnd(50) * i(gTrans4), 70 + rnd(200) * i(gTrans4), 90 + rnd(300) * i(gTrans4))
  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig, kpan
  aL = aL * gVol * gVol4
  aR = aR * gVol * gVol4
  outs aL, aR
  chnmix aL * rnd(0.52) * gVerb, "reverbsendl"
  chnmix aR * rnd(0.41) * gVerb, "reverbsendr"
endin

instr 120                              // drum 5
  p3 = 0.7                             // duration for this sound
  sig:a = tambourine(0.1 + rnd(0.4), p3 + rnd(0.3), 1000 + rnd(5000), 0.1 + rnd(0.5), 0, (80 + rnd(50)) * i(gTrans5), (130 + rnd(200)) * i(gTrans5), (390 + rnd(300)) * i(gTrans5))
  kpan:k = rspline:k(-1, 1, 0.1, 2)
  aL:a, aR:a pan2 sig * 0.6, kpan
  aL = aL * gVol * gVol5
  aR = aR * gVol * gVol5
  outs aL, aR
  chnmix aL * rnd(0.42) * gVerb, "reverbsendl"
  chnmix aR * rnd(0.51) * gVerb, "reverbsendr"
endin

instr Reverb
  revl:a = chnget:a("reverbsendl")
  revr:a = chnget:a("reverbsendr")
  denorm revl, revr
  kfb:k init 0.8
  kcf:k init 8000
  al:a, ar:a reverbsc revl, revr, 0.98, 11000
  outs al, ar
  chnclear "reverbsendl", "reverbsendr"
endin

instr 1999                             // the end
  event_i "e", 0, 0
endin
</CsInstruments>
<CsScore>
i 1999      14 1
i "Trigger" 0  14
i "Stop"    0  14
i "Reverb"  0  14
e
</CsScore>
</CsoundSynthesizer>
