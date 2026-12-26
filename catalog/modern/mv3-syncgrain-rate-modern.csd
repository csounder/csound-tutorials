<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-syncgrain-rate-modern.csd: One Number in syncgrain
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "vocal.aiff", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 8192, -20, 2)  // Hanning

// Esempio Cap.9.3_syncgrain_basic.csd

instr 1

  amp:k = 1      // Amplitude

  freq:k = 20    // density grain

  kpitch:k = 1   // grain pitch(negative =backwards)

  grsize:k = 0.004 // grain size (simile a Fof)

  fun1:i = 1     // file audio in tabella
  fun2:i = 3     // inviluppo grano
  olaps:i = 100  // numero di sovrapposizioni

  prate:k = p4   // timescale

  al:a = syncgrain(amp, freq, kpitch, grsize, prate, fun1, fun2, olaps)

  outs al, al

endin
</CsInstruments>
<CsScore>
i 1 0 10 1
s
i 1 0 10 100
s
</CsScore>
</CsoundSynthesizer>
