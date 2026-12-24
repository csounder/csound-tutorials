<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-dynamic-trigger-modern.csd: Drum Hits Trigger a Synth
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  Thresh:i = 0.1                     // change threshold
  Sig:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  Wait:i = 1000                      // prevent repeats wait time (in samples)
  Timer:k init 1001                  // initial timer value
  kRms:k = rms(Sig, 20)              // track amplitude
  SampTim:i = 0.01                   // time across which change in RMS will be measured
  RmsPrev:k = delayk(kRms, SampTim)  // delayed RMS (previous)
  Change:k = kRms - RmsPrev          // change
  if (Timer > Wait) then             // if we are beyond the wait time...
  Trig:k = Change > Thresh ? 1 : 0   // trigger if threshold exceeded
  Timer = Trig == 1 ? 0 : Timer      // reset timer when a trigger generated
  else                               // otherwise (we are within the wait time buffer)
  Timer += ksmps                     // increment timer
  Trig = 0                           // cancel trigger
  endif
  schedkwhen Trig, 0, 0, 2, 0, 0.1   // trigger a note event
endin

instr 2
  Env:a = transeg:a(0.2, p3, -4, 0)  // decay envelope
  Sig:a = poscil:a(Env, 400)         // 'ping' sound indicator
  outall Sig * 4.4                   // send audio to output
endin
</CsInstruments>
<CsScore>
i 1 0 45
</CsScore>
</CsoundSynthesizer>
