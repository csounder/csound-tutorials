<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-cross3-modern.csd: Cross Synthesis
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 8192, 20, 2)

instr 1
  a1:a = rand:a(44100)
  a2:a = diskin:a("speech1.aiff", 1)
  a2 = a2 * 32768
  a3:a = cross2(a1, a2, 512, 2, 3, 0.25)
  outall a3 / 32768
endin

instr 2
  a1:a = diskin:a("brahms.aif", 1)
  a1 = a1 * 32768
  a2:a = diskin:a("speech1.aiff", 1)
  a2 = a2 * 32768
  a3:a = cross2(a1, a2, 2048, 2, 3, 0.95)
  outall a3 / 32768
endin
</CsInstruments>
<CsScore>
i 2 0 7
s
i 1 0 7
</CsScore>
</CsoundSynthesizer>
