<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-zucco-flute-modern.csd: Waveguide Flute
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// Esempio Cap.10.1_wgflute.csd

gk1@global:k init 0.02                          // kjet, 0.1 to 0.9

gk2@global:k init 0.1                           // gain, 0.1 to 0.5

gk3@global:k init 1                             // Vibrato, .1 to 10
// valori iniziali

instr 1
  frq:i = cpsmidinn(p4)                         // controllo midi
  amp:i = 0.305 * p5 / 127
  a1:a = wgflute(amp, frq, gk1, 0.1, 0.1, gk2, gk3, 0.05, 1)
  env:k = linsegr:k(0, 2, 1, 0.2, 0.5, 0.2, 0)  // inviluppo d'ampiezza
  outs a1 * env, a1 * env
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
