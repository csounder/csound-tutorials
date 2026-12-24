<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-flanger-two-modern.csd: Flanger with a Triangle
// Iain McCurdy, Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gLFOShape@global:i = ftgen(0, 0, 2^12, 19, 0.5, 1, 180, 1)

instr 1
  Sig:a = pinkish(0.1)

  Mod:a = poscil:a(0.005, 0.05, gLFOShape)
  Offset:i = ksmps / sr
  Fdback:k = linseg:k(0.8, (p3 / 2) - 0.5, 0.95, 1, -0.95)

  aDelay:a init 0
  aDelay = vdelayx(Sig + aDelay * Fdback, Mod + Offset, 0.5, 128)

  aOut:a = linen:a((Sig + aDelay) / 2, 0.1, p3, 1)
  outs aOut * 2.7, aOut * 2.7
endin
</CsInstruments>
<CsScore>
i 1 0 25
</CsScore>
</CsoundSynthesizer>
