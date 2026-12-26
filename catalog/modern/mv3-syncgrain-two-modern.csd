<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-syncgrain-two-modern.csd: Two Streams of Synchronous Grains
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "vocal.aiff", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 8192, -20, 2)  // Hanning

// Esempio Cap.9.3_syncgrain2.csd

instr 1

  amp:k = 1                            // Amplitude

  freq1:k = randomi:k(0.1, 50, 0.5)    // density grain
  freq2:k = randomi:k(0.1, 50, 2)      // density grain
  pitch1:k = randomi:k(0.2, 2, 0.5)    // grain pitch(negative =backwards)
  pitch2:k = randomi:k(0.2, 2, 2)      // grain pitch(negative =backwards)
  grsize1:k = randomi:k(0.01, 0.1, 0.5) // grain size
  grsize2:k = randomi:k(0.01, 0.1, 1)  // grain size

  fun1:i = 1                           // file audio in tabella
  fun2:i = 3                           // inviluppo grano
  olaps:i = 100                        // numero di sovrapposizioni

  prate:k = 1                          // Timescale

  al:a = syncgrain(amp, freq1, pitch1, grsize1, prate, fun1, fun2, olaps)
  ar:a = syncgrain(amp, freq2, pitch2, grsize2, prate, fun1, fun2, olaps)

  outs al * 0.77, ar * 0.77

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
