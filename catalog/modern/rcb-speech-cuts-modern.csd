<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-cuts-modern.csd: Cut the Voice to the Beat
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  source:a = diskin:a("hamlet.aif", 1, 0, 1)  // a source breakbeat sample, wraparound lest it stop!

  // cuts in eighth notes per 4/4 bar, up to 4 bar phrases, up to 1
  // repeat in total (standard use) rare stuttering at 16 note speed,
  // no enveloping
  sig:a = bbcutm(source, 2.6937, 8, 4, 4, 1, 2, 0.1, 0)

  outs sig, sig
endin

instr 2                                       // stereo version
  source:a = diskin:a("hamlet.aif", 1, 0, 1)  // a source breakbeat sample, wraparound lest it stop!

  // cuts in eighth notes per 4/4 bar, up to 4 bar phrases, up to 1
  // repeat in total (standard use) rare stuttering at 16 note speed,
  // no enveloping
  sig1:a, sig2:a bbcuts source, source, 2.6937, 8, 4, 4, 1, 2, 0.1, 0

  outs sig1, sig2
endin
</CsInstruments>
<CsScore>
i 1 0  10
i 2 11 10
e
</CsScore>
</CsoundSynthesizer>
