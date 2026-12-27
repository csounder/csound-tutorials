<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-jagwani-live-grains-modern.csd: Live Granular
// Aman Jagwani. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gPitchratio@global:k init 1                  // Pitch, 0 to 4
gSgain@global:k init 1                       // S gain, 0 to 1
gTime@global:k init 1                        // Stretch, 0 to 4
gRgain@global:k init 0.6                     // R gain, 0 to 1
gGlobalamp@global:k init 1                   // Global, 0 to 1
gDuration@global:k init 0.02                 // Grain duration, 0.001 to 0.2
gGrainrate@global:k init 100                 // Grain rate, 0 to 1000
gReverbamt@global:k init 0.5                 // Reverb, 0 to 1
// Initialize the global variables.

gife@global:i = ftgen(0, 0, 16384, 20, 1, 1)
instr 1
  a1:a = diskin2:a("drumloop.aif", 1, 0, 1)  // the live input
  OwnR_1:a = a1
  a2:a = diskin2:a("drumloop.aif", 1, 0, 1)  // the live input
  OwnR_2:a = a2

  ain:a = (a1 + a2) * 0.5
  gifw@global:i = ftgen(0, 0, 2 * sr, 2, 0)
  aph:a = phasor:a(sr / (ftlen(gifw)))
  tablew ain, aph, gifw, 1

  kpitch:k = gPitchratio
  time:k = gTime
  syncgain:k = gSgain
  syncgain init 1
  rgain:k = gRgain
  rgain init 0
  glob:k = gGlobalamp
  kgd:k = gDuration
  kgd init 0.02 //  grain duration
  kds:k = gGrainrate
  kds init 100
  time init 1
  kpitch init 1
  kpr:k = time / (kds * kgd)       //  pointer rate

  prandom:k = rspline:k(-2, 2, 1, 5)
  len:i = nsamp(gifw)
  lens:i = len / sr
  lstartl:k = rspline:k(0, 1, 0.4, 10)
  lendl:k = rspline:k(0, 2, 0.3, 11)
  lstartr:k = rspline:k(0, 1, 0.4, 10)
  lendr:k = rspline:k(0, 2, 0.3, 11)

  sig1:a = syncloop(syncgain * 0.3, kds, kpitch, 0.02, kpr, 0, 2, gifw, gife, 4)

  sigl:a = syncloop(rgain * 0.3, kds, kpitch, kgd, prandom, lstartl, lendl, gifw, gife, 4)
  sigr:a = syncloop(rgain * 0.3, kds, kpitch, kgd, prandom, lstartr, lendr, gifw, gife, 4)

  outs ((sig1 + sigl) * glob) * 2.2, ((sig1 + sigr) * glob) * 2.2
  chnmix sig1 + sigl, "reverbsend"
  chnmix sig1 + sigr, "reverbsend"
endin

instr 100//reverbsc
  revamt:k = gReverbamt
  rev:a = chnget:a("reverbsend")
  kfb:k init 0.8
  kcf:k init 8000
  rev = butterhp(rev, 300)
  al:a, ar:a reverbsc rev, rev, kfb, kcf
  outs (al * revamt) * 2.2, (ar * 0.8 * revamt) * 2.2
  chnclear "reverbsend"
endin
</CsInstruments>
<CsScore>
i 1   0 14
i 100 0 14
e
</CsScore>
</CsoundSynthesizer>
