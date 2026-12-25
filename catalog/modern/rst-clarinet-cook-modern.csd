<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-clarinet-cook-modern.csd: Clarinet after Perry Cook
// Unknown author. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gfsin@global:i = ftgen(0, 0, 1024, 10, 1)
gfclarinetreed@global:i = ftgen(0, 0, 256, 7, 1, 80, 1, 156, -1, 40, -1)

// Clarinet Instrument based on Perry Cook's Clarinet

instr 4

  lvl:i = 0.2

  fcojitter:k = jitter(0.001, 0.2, 5)
  pressjitter:k = jitter(0.17, 0.2, 5)
  vibcpsjitter:k = jitter(0.2, 0.2, 5)
  vibampjitter:k = jitter(0.03, 0.2, 5)

  reedbell:a init 0
  cps:i = p4 * 2

  ifco:i = 1000
  kfco:k = ifco + (ifco * fcojitter)

  bore:i = 1 / cps - 15 / sr

  press1:i = random:i(1.3, 2)
  press2:i = random:i(1.3, 2)

  // I got the envelope from Perry Cooke's Clarinet.
  env1:k = linseg:k(0, 0.005, 0.55 + 0.3 * press1, p3 - 0.015, 0.55 + 0.3 * press2, 0.01, 0)
  envibr:k = linseg:k(0, 0.1, 0, 0.9, 1, p3 - 1, 1)  // Vibrato envelope

  // Supposedly has something to do with reed stiffness?
  emboff:k = 0.2

  // Breath Pressure
  vibamp:k = 0.1 * envibr + vibampjitter
  vibcps:k = 5 + vibcpsjitter
  avibr:a = oscil:a(vibamp, vibcps, gfsin)
  pressm:a = env1 + avibr + pressjitter

  // Reflection filter from the bell is lowpass.
  refilt:a = tone(reedbell, ifco)

  // The delay from bell to reed.
  bellreed:a = delay(refilt, bore)

  // Back pressure and reed table look up.
  sum2:a = -pressm - 0.95 * refilt - emboff
  reedtab:a = tablei:a(sum2 * 0.25 + 0.34, gfclarinetreed, 1, 0.5)
  mult1:a = sum2 * reedtab

  // Forward Pressure
  sum1:a = pressm + mult1

  reedbell = delay(sum1, bore)

  ofilt:a = atone(reedbell, ifco)

  testtone:a = oscili:a(0.2, p4 * 2)

  tot:a = ofilt * lvl + testtone
  outs tot, tot

  fftsize:i = 1024
  wtype:i = 1                                        // cleaner with hanning window
  fsig:f = pvsanal(ofilt, fftsize, fftsize / 4, fftsize, wtype)
  kfr:k, amp:k pvspitch fsig, 0.01

endin
</CsInstruments>
<CsScore>
t 0 400

// Clarinet
//    Start  Dur    Amp      Pitch   Press  Filter
// (20000) (8.00-9.00) (0-2) (500-1200) (0-1)
i 4 0 16 130.813  // 129-131
i 4 + 4  138.595
i 4 . 2  155.564
i 4 . 2  164.819
i 4 . 2  174.609
i 4 . 2  311.127
i 4 . 4  130.813
i 4 + 32 261.626  // 259 - 262
i 4 + 16 261.626
i 4 + 4  277.190
i 4 . 2  311.127
i 4 . 2  329.637
i 4 . 2  349.218
i 4 . 2  622.254
i 4 . 4  261.626
i 4 + 32 523.251  // 516 - 521
i 4 + 16 523.251
i 4 + 4  554.38
i 4 . 2  622.254
i 4 . 2  659.274
i 4 . 2  698.436
i 4 . 2  1244.508
i 4 . 4  523.251
i 4 + 32 1046.502  // 1051-1056
</CsScore>
</CsoundSynthesizer>
