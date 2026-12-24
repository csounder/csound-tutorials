<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sc-lag-modern.csd: Lag
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  // smooth a krate signal
  kx:k = floor(line(0, p3, 10))
  kx2:k = sc_lag(kx, 0.1)
endin

instr 2
  // smooth an audio signal
  midi:k = floor(line(60, p3, 72) / 2) * 2
  freq:a = upsamp(mtof(midi))
  freqsmooth:a = sc_lag(freq, 1)
  a1:a = oscili(1, freq)
  a2:a = oscili(1, freqsmooth)
  outch 1, a1
  outch 2, a2
endin
</CsInstruments>
<CsScore>
i 1 0 5
i 2 0 10
</CsScore>
</CsoundSynthesizer>
