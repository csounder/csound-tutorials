<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pitchamdf-modern.csd: Follow the Pitch, Time Method
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111)  // sawtooth

instr 1                         // clean audio

  sig:a = soundin(p4)
  outs sig * 0.85, sig * 0.85
endin

instr 2                         // use pitch

  sig:a = soundin(p4)
  sig = tone(sig, 1000)         // lowpass-filter
  cps:k, krms:k pitchamdf sig, 100, 500, 200
  sig = poscil:a(krms, cps, 1)  // re-synthesize with sawtooth
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0  3 "fox.wav"
i 2 3  3 "fox.wav"
i 1 6  3 "mary.wav"
i 2 9  3 "mary.wav"
i 1 12 3 "beats.wav"
i 2 15 3 "beats.wav"
e
</CsScore>
</CsoundSynthesizer>
