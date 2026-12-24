<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-4-modern.csd: Futile Movement: Any Interval
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gWfm@global:i = ftgen(0, 0, 4097, 10, 1)
gAmpFn@global:i = ftgen(0, 0, 1024, -20, 6, 1, 1.2)       // gaussian window

opcode EndlessGlissSynth, a, kkkiiiip
  Phase:k, Centre:k, Intvl:k, AmpFn:i, Wfm:i, RndPhs:i, Layers:i, iCount:i xin
  LPhs:k = wrap:k(Phase + ((iCount - 1) / Layers), 0, 1)  // calculate phase for this layer (and wrap within the range 0 to 1)
  Amp:k = tablei:k(LPhs, AmpFn, 1)                        // read amplitude from spectral envelope
  Range:k = Layers * Intvl                                // complete texture range (in semitones)
  Note:k = limit:k(Centre - (Range * 0.5) + (Range * LPhs), 0, 127) // calculate note (number)
  AmpScl:k = scale(logcurve:k(Note / 127, 4), 0.01, 1)    // amplitude scaling. (attenuate higher notes)
  a1:a = poscil:a(Amp * AmpScl, cpsmidinn(Note), Wfm, rnd(RndPhs))
  if iCount < Layers then                                 // call next layer (if required)
  mix:a = EndlessGlissSynth(Phase, Centre, Intvl, AmpFn, Wfm, RndPhs, Layers, iCount + 1)
  endif
  xout a1 + mix                                           // return audio to caller instrument
endop

instr 1
  Amp:k = p4
  Layers:i = p5                                           // number of layers
  Intvl:k init p6                                         // gap between adjacent layers
  Centre:k init p7                                        // central pitch as a note number
  Phase:k = phasor:k(p8 / Layers)
  RndPhs:i = p9                                           // random initial phase amount
  Mix:a = EndlessGlissSynth(Phase, Centre, Intvl, gAmpFn, gWfm, RndPhs, Layers)
  Env:a = linsegr:a(0, 0.01, 1, 0.01, 0)
  outall Mix * Amp * Env
endin
</CsInstruments>
<CsScore>
// amp--layers--intvl--centre--rate--RndPhs
i 1 0  14 0.7 6  12  60 0.15 0
i 1 15 14 0.2 40 3   60 0.2  0
i 1 30 14 0.2 40 0.5 72 2    0
</CsScore>
</CsoundSynthesizer>
