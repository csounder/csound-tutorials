<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-syncgrain-keys-modern.csd: New Grains for Every Key
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "vocal.aiff", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 8192, -20, 2)  // Hanning

// Esempio Cap.9.3_syncgrain_midi.csd

instr 1

  amp:i = 1 * p5 / 127
  ipitch:i = cpsmidinn(p4)
  kpitch:k = scale(ipitch, 1, 1.01) // riscala pitch tra 1 e 1.01

  // gli opcode birnd e rnd produrranno valori diversi ad ogni trigger midi

  freq1:k = birnd(50)           // density grain,bipolar random
  freq2:k = birnd(50)           // density grain

  grsize1:k = rnd(0.1)          // grain size,unipolar random
  grsize2:k = rnd(0.2)          // grain size

  fun1:i = 1                    // file audio in tabella
  fun2:i = 3                    // inviluppo grano
  olaps:i = 100                 // numero di sovrapposizioni

  prate:k = 1                   // timescale

  al:a = syncgrain(amp, freq1, kpitch, grsize1, prate, fun1, fun2, olaps)
  ar:a = syncgrain(amp, freq2, kpitch, grsize2, prate, fun1, fun2, olaps)

  clip1:a = clip(al, 0, 0dbfs)  // previene il clip entro un limite fissato
  clip2:a = clip(ar, 0, 0dbfs)

  kadsr:k = madsr:k(0.4, 1, 0.5, 0.2)

  outs (clip1 * kadsr) * 0.8, (clip2 * kadsr) * 0.8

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
