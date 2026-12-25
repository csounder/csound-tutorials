<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-flooper-modes-modern.csd: Loop Forward, Loop Backward
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "beats.wav", 0, 0, 0)

// Esempio Cap.8.4_flooper2

instr 1
  amp:k = 0.6   // ampiezza
  kpitch:k = 1  // velocitâ¡ lettura
  kstart:k = 0  // punto di inizio lettura file
  end:k = 1     // punto finale lettura file
  cross:k = 0.005 // crossfade per il loop
  ifn:i = 1     // tabella con il file da aprire
  imode:i = p4  // con imode = 1 il file viene letto al contrario

  aout:a = flooper2(amp, kpitch, kstart, end, cross, ifn, 0, imode)

  outall aout
endin
</CsInstruments>
<CsScore>
i 1 0 4 0
s
i 1 0 4 1
s
</CsScore>
</CsoundSynthesizer>
