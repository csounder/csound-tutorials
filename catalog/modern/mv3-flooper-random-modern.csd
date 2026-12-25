<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-flooper-random-modern.csd: A Loop that Cannot Decide
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "beats.wav", 0, 0, 0)

// Esempio Cap.8.4B_flooper2

instr 1
  amp:k = 0.6                                             // ampiezza
  kpitch:k = randomi:k(0.5, 2, 1)                         // velocitâ lettura
  kstart:k = randomh:k(0, 1, 4)                           // punto iniziale
  end:k = randomh:k(1, 2, 4)                              // punto finale
  cross:k = 0.005                                         // crossfade per il loop
  ifn:i = 1                                               // tabella con il file da aprire

  out1:a = flooper2(amp, kpitch, kstart, end, cross, ifn, 0, 0) // lettura normale
  out2:a = flooper2(amp, kpitch, kstart, end, cross, ifn, 0, 1) // lettura contrario

  outs out1, out2

endin
</CsInstruments>
<CsScore>
i 1 0 20 0
s
</CsScore>
</CsoundSynthesizer>
