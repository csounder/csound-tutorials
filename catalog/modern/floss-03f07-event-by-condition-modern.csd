<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-03f07-event-by-condition-modern.csd: Beeps When It Gets Loud
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Joachim Heintz

seed 0                        // random seed different each time

instr 1                       // master instrument
  choose:i = p4               // 1 = real time audio, 2 = random amplitude movement
  thresh:i = -12              // threshold in dB
  stat:k init 1               // 1 = under the threshold, 2 = over the threshold
  // ;choose input signal
  if choose == 1 then
  ain:a = inch:a(1)
  else
  kdB:k = randomi:k(-18, -6, 1)
  ain = pinkish(ampdb(kdB))
  endif
  // ;measure amplitude and trigger subinstruments if threshold is crossed
  afoll:a = follow(ain, 0.1)  // measure mean amplitude each 1/10 second
  kfoll:k = downsamp(afoll)
  if stat == 1 && dbamp(kfoll) > thresh then // transition down->up
  event "i", 2, 0, 1          // call instr 2
  stat = 2                    // change status to "up"
  elseif stat == 2 && dbamp(kfoll) < thresh then // transition up->down
  event "i", 3, 0, 1          // call instr 3
  stat = 1                    // change status to "down"
  endif
endin

instr 2                       // triggered if threshold has been crossed from down to up
  sig:a = poscil:a(0.2, 500)
  env:a = transeg:a(1, p3, -10, 0)
  outs (sig * env) * 2.9, (sig * env) * 2.9
endin

instr 3                       // triggered if threshold has been crossed from up to down
  sig:a = poscil:a(0.2, 400)
  env:a = transeg:a(1, p3, -10, 0)
  outs (sig * env) * 2.9, (sig * env) * 2.9
endin
</CsInstruments>
<CsScore>
i 1 0 40 2  // change p4 to "1" for live input
e
</CsScore>
</CsoundSynthesizer>
