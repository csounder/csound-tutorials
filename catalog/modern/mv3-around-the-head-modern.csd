<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-around-the-head-modern.csd: Four Times around the Head
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Esempio Cap.3.12_audio 3d

instr 1

  a1:a = diskin2:a("vocal.aiff", 1, 0, 1)
  kaz:k = linseg:k(0, p3, 1440)  // 4 rotazioni complete (360ï¿½ * 4)
  left:a, right:a hrtfmove2 a1, kaz, 0, "hrtf-left.dat", "hrtf-right.dat"
  outs left * 4.5, right * 4.5

endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
