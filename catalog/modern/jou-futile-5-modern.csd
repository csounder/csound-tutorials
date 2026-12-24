<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-5-modern.csd: Futile Movement: Endless Comb Filter
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gAmpFn@global:i = ftgen(0, 0, 1024, 7, 0, 512, 1, 512, 0) // triangle

opcode EndlessGlissComb, a, akkkiip
  Sig:a, Phase:k, Centre:k, Intvl:k, AmpFn:i, Layers:i, iCount:i xin
  LPhs:k = wrap:k(Phase + ((iCount - 1) / Layers), 0, 1)  // phase position for this layer
  Amp:k = tablei:k(LPhs, AmpFn, 1)                        // read amplitude from spectral envelope
  Range:k = Layers * Intvl                                // complete texture range (in semitones)
  Note:k = limit:k(Centre - (Range * 0.5) + (Range * LPhs), 0, 127) // calculate note (number)

  del:a = interp(1 / cpsmidinn(Note))                     // convert pitch to delay time
  Res:a = flanger(Sig, del, 0.999)                        // comb filter (flanger)
  Res = dcblock2(Res)                                     // remove DC offset

  if iCount < Layers then                                 // create next layer (if required)
  Mix:a = EndlessGlissComb(Sig, Phase, Centre, Intvl, AmpFn, Layers, iCount + 1)
  endif
  xout Res * Amp + Mix                                    // return this layer audio and all subsequent layers to caller instrument
endop

instr 1
  Amp:k = 0.2
  Layers:i = 24                                           // number of layers
  Intvl:k init 3                                          // gap between adjacent layers
  Centre:k init 60                                        // central pitch as a note number
  Phase:k = phasor:k(-0.05 / Layers)

  // generate some audio
  Sig:a = dust2:a(0.5, 10)                                // generate some audio dust
  Sig = butlp(Sig, cpsoct(randomi:k(6, 12, 8, 1)))        // random LP filtering

  Mix:a = EndlessGlissComb(Sig, Phase, Centre, Intvl, gAmpFn, Layers)
  outall Mix * 3
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
