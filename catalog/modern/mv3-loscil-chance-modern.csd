<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-loscil-chance-modern.csd: A Sample at Random Speeds
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "loop1.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 0, 1, "loop2.wav", 0, 0, 0)
Tab5@global:i = ftgen(5, 0, 4096, 10, 1)

// Esempio Cap.8.0_loscil

gsig1@global:a init 0                   // inizializzo le variabili globali
gsig2@global:a init 0

instr 1

  amp:i = p4
  kpitch:k = poscil:k(p5, p6, 5)        // varia la velocitâ¡ di lettura
  ifn:i = 1
  // vibrato
  averageamp:k = 4
  averagefreq:k = kpitch
  vib:k = vibr(averageamp, averagefreq, 5)
  // lettura samples
  a1:a, a2:a loscil amp, kpitch + vib, ifn, p7

  // bandpass filter
  cutoff:k = randomi:k(100, 14000, 10)  // curva random per filtro
  band:k = 1000                         // larghezza di banda
  filt1:a = butterbp(a1, cutoff, band)  // filtro passabanda
  filt2:a = butterbp(a2, cutoff, band)
  out1:a = balance(filt1, a1)           // bilanciamento audio dei due segnali
  out2:a = balance(filt2, a2)
  // uscita
  env:k = linseg:k(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)
  outs (out1 * env) * 0.4, (out1 * env) * 0.4
  vincr gsig1, out1 * env               // assegno la variabile a1 alla variabile globale
  vincr gsig2, out1 * env

endin

instr 2                                 // reverb
  // prende in ingresso le variabili globali
  aL:a, aR:a freeverb gsig1, gsig2, 0.9, 0.35, sr, 0
  outs aL * 0.4, aR * 0.4
  clear gsig1, gsig2                    // azzera la memoria per evitare accumulo

endin
</CsInstruments>
<CsScore>
i 2 0 9
i 1 0 1 1 .1 1  1
i 1 1 2 1 .2 .5 2
i 1 3 1 1 .3 .4 1
i 1 4 2 1 .4 .3 2
</CsScore>
</CsoundSynthesizer>
