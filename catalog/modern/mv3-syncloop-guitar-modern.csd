<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-syncloop-guitar-modern.csd: Grains that Loop
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "vocal.aiff", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 8192, -20, 2)  // Hanning

// Esempio Cap.9.4_syncloop.csd

turnon 2
gsig1@global:a init 0               // inizializzo le variabili globali
gsig2@global:a init 0
instr 1999                          // the end
  event_i "e", 0, 43
endin

instr 1

  amp:k = p4                        // ampiezza

  freq:k = randomi:k(0.001, 30, 1)  // density grain (1 a 100)
  kpitch:k = randomi:k(0.2, 2, 1)   // grain pitch(negative =backwards)
  grsize:k = randomi:k(0.01, 0.1, 0.1) // grain size

  fun1:i = 1                        // file audio in tabella
  fun2:i = 3                        // inviluppo grano
  olaps:i = 100                     // numero di sovrapposizioni

  kstart:k = 1                      // sezione per il loop
  end:k = 2

  prate:k = 1                       // timescale

  al:a = syncloop(amp, freq, kpitch, grsize, prate, kstart, end, fun1, fun2, olaps)
  ar:a = syncloop(amp, freq, kpitch, grsize, prate, kstart + 0.2, end - 0.2, fun1, fun2, olaps)

  clip1:a = clip(al, 0, 0.9)
  clip2:a = clip(ar, 0, 0.9)

  outs clip1 * 0.7, clip2 * 0.7
  vincr gsig1, clip1
  vincr gsig2, clip2

endin

instr 2                             // reverb
  // prende in ingresso le variabili globali
  aL:a, aR:a reverbsc gsig1, gsig2, 0.9, 12000, sr, 0
  outs aL * 0.7, aR * 0.7
  clear gsig1, gsig2                // azzera la memoria per evitare accumulo

endin
</CsInstruments>
<CsScore>
i 1999 0 43  // stops after 43 seconds

i 1 0 40 1 .1 4
</CsScore>
</CsoundSynthesizer>
