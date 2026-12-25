<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-flooper-crossfade-modern.csd: Four Loops Dissolve
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab10@global:i = ftgen(10, 0, 0, 1, "loop1.wav", 0, 0, 0)
Tab11@global:i = ftgen(11, 0, 0, 1, "loop2.wav", 0, 0, 0)
Tab12@global:i = ftgen(12, 0, 0, 1, "loop3.wav", 0, 0, 0)
Tab13@global:i = ftgen(13, 0, 0, 1, "loop4.wav", 0, 0, 0)

// Esempio Cap.8.5_flooper2(crossfading)

turnon 2                                      // reverb sempre attivo
gsig1@global:a init 0                         // inizializzo la variabile globale
gsig2@global:a init 0
instr 1999                                    // the end
  event_i "e", 0, 39
endin

instr 1

  pitch1:k = randomi:k(0.5, 10, 0.1)          // variazioni random pitch
  pitch2:k = randomi:k(0.5, 10, 1.2)
  pitch3:k = randomi:k(0.5, 10, 0.3)
  pitch4:k = randomi:k(0.5, 10, 1.4)

  gstart1@global:k = randomh:k(0.01, 2, 0.1)  // punto d'inizio lettura
  gstart2@global:k = randomh:k(0.01, 2, 0.2)
  gstart3@global:k = randomh:k(0.01, 2, 0.3)
  gstart4@global:k = randomh:k(0.01, 2, 0.4)

  gend1@global:k = randomh:k(2.1, 5, 0.5)     // punto finale lettura
  gend2@global:k = randomh:k(2.1, 5, 0.6)
  gend3@global:k = randomh:k(2.1, 5, 0.7)
  gend4@global:k = randomh:k(2.1, 5, 0.8)

  // imode : 0 forward, 1 backward, 2 back-and-forth
  imode:i = rnd(2)                            // punto finale lettura

  // asig flooper2 kamp, kpitch, kloopstart, kloopend, kcrossfade, ifn
  in1:a = flooper2(1, pitch1, gstart1, gend1, 0.0005, 10, 0, imode)
  in2:a = flooper2(1, pitch2, gstart2, gend2, 0.0005, 11, 0, imode)
  in3:a = flooper2(1, pitch3, gstart3, gend3, 0.0005, 12, 0, imode)
  in4:a = flooper2(1, pitch4, gstart4, gend4, 0.0005, 13, 0, imode)

  // tecnica di dissolvenza incrociata

  kx:k = randomi:k(0, 1, 0.5)
  ky:k = randomi:k(0, 1, 2)

  k1:k = (1 - kx) * (1 - ky)
  k2:k = kx * (1 - ky)

  aout:a = in1 * k1 + in2 * k2 + in3 * k1 + in4 * k2 // uscita globale

  // moog filtro
  kcf:k = randomi:k(100, 12000, 5)
  res:k = randomi:k(0.1, 0.9, 1)

  filt:a = moogladder(aout, kcf, res)

  // autopan
  kpan:k = randi:k(1, 1, -1)

  aL:a, aR:a pan2 filt, kpan

  outs aL, aR

  vincr gsig1, aL                             // invia il segnale al riverbero
  vincr gsig2, aR

endin

instr 2                                       // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.9, 12000, sr, 0.5, 1
  outs aL, aR
  clear gsig1, gsig2                          // azzera la memoria per evitare accumulo

endin
</CsInstruments>
<CsScore>
i 1999 0 39  // stops after 39 seconds

i 1 0 36
</CsScore>
</CsoundSynthesizer>
