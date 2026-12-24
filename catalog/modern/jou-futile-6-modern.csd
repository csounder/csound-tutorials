<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-6-modern.csd: Futile Movement: Scales and Arpeggios
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gAmpFn@global:i = ftgen(0, 0, 1024, 7, 0, 512, 1, 512, 0)

opcode EndlessScale, 0, kkkkkkkiiip
  Rate:k, Centre:k, Step:k, Intvl:k, Dur:k, RndWhen:k, Arp:k, InsNum:i, AmpFn:i, Layers:i, iCount:i xin
  trig:k = metro(Rate)

  Range:k = Layers * Intvl                                // range of entire texture
  Base:k = Centre - (int(Layers / 2) * Intvl)             // base note (number) of texture
  Note:k init i(Base) + ((iCount - 1) * i(Intvl))         // initial note

  if trig == 1 then
  Amp:k = table:k((Note - Base) / (Layers * Intvl), AmpFn, 1) // read amplitude from spectral envelope
  event "i", InsNum, rnd(RndWhen) + ((iCount - 1) * Arp), Dur, Note, Amp, iCount // call note
  Note = wrap:k(Note + Step, Base, Base + (Layers * Intvl)) // increment note
  endif

  if iCount < Layers then                                 // call next layer (if required)
  EndlessScale Rate, Centre, Step, Intvl, Dur, RndWhen, Arp, InsNum, AmpFn, Layers, iCount + 1
  endif

endop

instr 1
  Rate:k = p4                                             // rate of notes (per second)
  trig:k = metro(Rate)
  Centre:k init p5                                        // centre note (note number)
  Step:k init p6                                          // step size (semitones)
  Intvl:k init p7                                         // interval between layers
  Layers:i = p8                                           // number of layers
  InsNum:i = 3                                            // instrument number of instr to play a sound
  Dur:k = 3 / Rate                                        // note duration
  RndWhen:k = p9                                          // range of random note start time
  Arp:k = p10                                             // arpeggiation time
  EndlessScale Rate, Centre, Step, Intvl, Dur, RndWhen, Arp, InsNum, gAmpFn, Layers
endin

instr 3                                                   // a pluck sound
  cps:i = cpsmidinn(p4)
  amp:i = p5
  env:a = expsegr:a(1, 0.1, 0.001)
  ImpEnv:a = expseg:a(0.0001, 0.001, 1, 10 / cps, 0.0001, 1, 0.0001)
  xcite:a = butlp(pinkish:a(ImpEnv * amp), limit:i(cps * 2, 0, sr / 2))
  a1:a = wguide1(xcite, cps, limit:i(cps * 16, 0, sr / 2), 0.999)
  a1 = dcblock2(a1)
  outs a1 * env, a1 * env
endin
</CsInstruments>
<CsScore>
// p4p5p6p7p8p9p10
// rate--centre--step--intvl--layers--RndWhen--Arp
i 1 0  14 2 60 1   12 8  0 0
i 1 15 14 2 60 0.5 12 8  0 0
i 1 30 14 4 48 2   5  12 0 0.333333
</CsScore>
</CsoundSynthesizer>
