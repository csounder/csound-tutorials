<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-loop-into-voice-modern.csd: A Voice Turns into a Drum Loop
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig1:a, sig3:a diskin2 "hamlet-stereo.aif", 1, 0, 1
  sig2:a, sig4:a diskin2 "110Jazzy.wav"

  fsig1:f = pvsanal(sig1, 4096, 1024, 4096, 0)
  fsig2:f = pvsanal(sig2, 4096, 1024, 4096, 0)
  kcross:k = line:k(0.7, p3, 1)  // progressive cross-synthesis
  fcross:f = pvscross(fsig1, fsig2, 1 - kcross, kcross)

  across:a = pvsynth(fcross)
  outs across * 0.73, across * 0.73
endin
</CsInstruments>
<CsScore>
i 1 0 6

e
</CsScore>
</CsoundSynthesizer>
