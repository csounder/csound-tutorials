<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-clip-modern.csd: Clip
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1               // white noise

  arnd:a = rand:a(1)  // full amlitude
  // Clip the noisy waveform's amplitude to 0.5
  a1:a = clip(arnd, 2, 0.5)
  outs a1, a1

endin

instr 2               // white noise

  arnd:a = rand:a(1)  // full amlitude
  // Clip the noisy waveform's amplitude to 0.1
  a1:a = clip(arnd, 2, 0.1)
  outs a1, a1

endin
</CsInstruments>
<CsScore>
// Play Instrument #1 for one second.
i 1 0 1
// Play Instrument #2 for one second.
i 1 2 1
e
</CsScore>
</CsoundSynthesizer>
