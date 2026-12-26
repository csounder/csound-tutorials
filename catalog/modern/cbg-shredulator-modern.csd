<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-shredulator-modern.csd: Shredulator
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by host

opcode SHREDULATOR_LAYER, a, kkkkkkkikkp
  MaxDelay:k, Depth:k, Rate:k, Granulation:k, Transpose:k, TransRand:k, Time:k, Handle1:i, Feedback:k, PrePost:k, iCount:i xin
  Dly1:k = randomh:k(0, i(MaxDelay) * Depth, Rate, 1) // delay time
  Amp1:k = trandom(changed(Dly1), -Granulation * 60, 0)
  Transpose1_2:k = trandom(changed(Dly1), Transpose - (2 * Transpose * TransRand), Transpose)
  fsigOut:f = pvsbufread(Time - Dly1, Handle1)       // read from buffer
  fsigGran:f = pvsgain(fsigOut, ampdbfs(Amp1))
  fScale:f = pvscale(fsigGran, semitone(Transpose1_2))
  fsigFB:f = pvsgain(fScale, Feedback)               // create feedback signal for next pass
  if PrePost == 1 then
  Dly:a = pvsynth(fsigGran)                          // resynthesise read buffer output
  else
  Dly = pvsynth(fScale)                              // resynthesise read buffer output
  endif
  xout Dly
endop

instr 1
  MaxDelay:k init 3.7                                // Delay: Maximum delay, 0.1 to 8

  Semitones:k init 5                                 // Transpose: Semitones, -12 to 12
  Cents:k init 0                                     // Transpose: Cents, -100 to 100
  TransRand:k init 0.35                              // Transpose: Randomize, 0 to 1
  Depth:k init 0.2                                   // Delay: Depth, 0 to 1
  Rate:k init 10                                     // Delay: Rate, 0.1 to 500
  Transpose:k = Semitones + Cents * 0.01
  Feedback:k init 0.5                                // Delay: Feedback, 0 to 1
  Width:k init 1                                     // Output: Width, 0 to 1
  DryWetMix:k init 1                                 // Output: Dry/wet mix, 0 to 1
  Level:k init 1                                     // Output: Level, 0 to 1
  FFTindex:k init 4                                  // Delay: FFT size, 1 to 6: 128 | 256 | 512 | 1024 | 2048 | 4096

  Granulation:k init 0.2                             // Delay: Granulation, 0 to 1
  PrePost:k init 2                                   // Transpose: Pre/post, 1 to 2: Pre | Post

  iFFTsizes:i[] = fillarray:i(128, 256, 512, 1024, 2048, 4096) // array of FFT size values

  // aL        diskin    "JAG.wav",1,0,1                                         ; read in sound file
  // aL        poscil    0.4,300
  // aR        =        aL
  aL:a = diskin2:a("fox.wav", 1, 0, 1)               // the live input
  aR:a = aL

  if changed(MaxDelay, FFTindex) == 1 then
  reinit RESTART
  endif
RESTART:

  FFTsize:i = iFFTsizes[i(FFTindex) - 1]             // retrieve FFT size value from array

  fsigInL:f = pvsanal(aL, FFTsize, FFTsize / 4, FFTsize, 1) // FFT analyse audio
  fsigInR:f = pvsanal(aR, FFTsize, FFTsize / 4, FFTsize, 1) // FFT analyse audio
  fsigFB:f = pvsinit(FFTsize)                        // initialise feedback signal
  fsigMixL:f = pvsmix(fsigInL, fsigFB)               // mix feedback with input
  fsigMixR:f = pvsmix(fsigInR, fsigFB)               // mix feedback with input

  Handle1:i, Time:k pvsbuffer fsigMixL, i(MaxDelay)  // create a circular fsig buffer

  Layers:k = 1

  Dly:a = SHREDULATOR_LAYER(MaxDelay, Depth, Rate, Granulation, Transpose, TransRand, Time, Handle1, Feedback, PrePost, i(Layers))
  Mix:a = ntrpol:a(aL, Dly, DryWetMix)               // dry/wet audio mix
  outs Mix * Level, Mix * Level * (1 - Width)

  Handle2:i, Time pvsbuffer fsigMixR, i(MaxDelay)    // create a circular fsig buffer
  Dly = SHREDULATOR_LAYER(MaxDelay, Depth, Rate, Granulation, Transpose, TransRand, Time, Handle2, Feedback, PrePost, i(Layers))
  Mix = ntrpol:a(aR, Dly, DryWetMix)                 // dry/wet audio mix
  outs Mix * Level * (1 - Width), Mix * Level

endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
