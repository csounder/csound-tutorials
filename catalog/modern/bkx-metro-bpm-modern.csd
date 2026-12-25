<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-metro-bpm-modern.csd: A Metronome in Beats per Minute
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 1

  pch:k = random:k(1, 20)          // produce values at k-rate
  bpm:k = line:k(840, p3, 60)
  // ktrig   metrobpm    kbpm, 0 ; bpm, trig or gate - 0 = pure trigger, 1 = always on, .5 square
  // metro bpm rate, phase, gate
  gate:k = line:k(0.01, p3, 0.8)
  trig:k = metrobpm(bpm, 0, gate)  // bpm, trig or gate - 0 = pure trigger, 1 = always on, .5 square
  val:k = samphold:k(pch, trig)    // change value whenever ktrig = 1
  sig:a = buzz(0.01, 220, val, 1)  // harmonics
  outs (sig * trig) * 85, (sig * trig) * 85

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
