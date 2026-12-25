<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-chorus-voices-modern.csd: Virtual Sound: Chorus in Two Ways
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// chorus.orc
instr 1
  del:i = 0.02  // delay in seconds
  a1:a = soundin("virtualsound_voice.wav")
  ar0:a delayr del
  // delayw stands after the taps
  // randi/deltapi pair n.1
  k1:k = randi:k(del / 2, 3, 1)
  ar1:a = deltapi(del / 2 + k1)
  // randi/deltapi pair  n.2
  k2:k = randi:k(del / 2, 3.5, 0.5)
  ar2:a = deltapi(del / 2 + k2)
  // randi/deltapi pair  n.3
  k3:k = randi:k(del / 2, 2.9, 0.3)
  ar3:a = deltapi(del / 2 + k3)
  // randi/deltapi pair  n.4
  k4:k = randi:k(del / 2, 2.1, 0.1)
  ar4:a = deltapi(del / 2 + k4)
  delayw a1
  // final mix
  aout:a = ar1 + ar2 + ar3 + ar4
  outall (aout / 4) * 2.4
endin

instr 2
  del:i = 20    // delay in milliseconds
  a1:a = soundin("virtualsound_voice.wav")
  // randi/deltapi pair n.1
  k1:k = randi:k(del / 2, 3, 1)
  ar1:a = vdelay(a1, del / 2 + k1, 1000)
  // randi/deltapi pair n.2
  k2:k = randi:k(del / 2, 3.5, 0.5)
  ar2:a = vdelay(a1, del / 2 + k2, 1000)
  // randi/deltapi pair n.3
  k3:k = randi:k(del / 2, 2.9, 0.3)
  ar3:a = vdelay(a1, del / 2 + k3, 1000)
  // randi/deltapi pair n.4
  k4:k = randi:k(del / 2, 2.1, 0.1)
  ar4:a = vdelay(a1, del / 2 + k4, 1000)
  // final mix
  aout:a = ar1 + ar2 + ar3 + ar4
  outall (aout / 4) * 2.4
endin
</CsInstruments>
<CsScore>
// chorus.sco
i 1 0 5
i 2 6 5
</CsScore>
</CsoundSynthesizer>
