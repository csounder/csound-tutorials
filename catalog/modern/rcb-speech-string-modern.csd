<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-string-modern.csd: A Voice inside a String
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig:a = soundin("sp_hamlet.aif")
  kfr:k = linseg:k(200, p3 / 2, 5000, p3 / 2, 100)
  fdbgain:i = 0.95
  stres:a = streson(sig, kfr, fdbgain)

  // The resonance can get quite loud.
  // So we'll clip the signal at 30,000.
  a1:a = clip(stres, 1, 30000)
  outall a1 * 0.42
endin
</CsInstruments>
<CsScore>
// streson.sco
// Written by Kevin Conder
// Play Instrument #1 for five seconds.
i 1 0 18
e
// streson.sco
</CsScore>
</CsoundSynthesizer>
