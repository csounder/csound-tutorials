<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-tone-modern.csd: Tone
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig:a = diskin2:a("beats.wav", 1)
  outs sig * 0.85, sig * 0.85
endin

instr 2

  ton:k = line:k(10000, p3, 0)  // all the way down to 0 Hz
  sig:a = diskin2:a("beats.wav", 1)
  sig = tone(sig, ton)          // half-power point at 500 Hz
  outs sig * 0.85, sig * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2

e
</CsScore>
</CsoundSynthesizer>
