<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-nowarpdelay-modern.csd: A Delay That Does Not Warp
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// UDO for the delay, this saves having to repeat a lot of code for both channels

opcode pvsdelay(ain:a, DlyTim:k, FBamt:k, MaxDelay:i, FFTsize:i, overlap:i, winsize:i, wintype:i):a
  f_FB:f = pvsinit(FFTsize, overlap, winsize, wintype, 0) // initialise feedback fsig
  f_Dry:f = pvsanal(ain, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  f_Mix:f = pvsmix(f_Dry, f_FB)          // mix audio input with feedback signal
  buffer:i, time:k pvsbuffer f_Mix, MaxDelay + 1 / ksmps // buffer fsig
  handle:k init buffer                   // initialise handle to buffer
  read:k = time - DlyTim                 // READ POINTER LAGS BEHIND WRITE POINTER BY gkdlt SECONDS
  f_Delay:f = pvsbufread(read, handle)   // read buffer
  f_FB = pvsgain(f_Delay, FBamt)         // create feedback f-signal for next pass
  aresyn:a = pvsynth(f_Delay)            // resynthesize the f-signal as an audio signal
  xout aresyn                            // send audio back to caller instrument
endop

instr 1

  InL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  InR:a = InL
  InGain:k = 1                           // In gain, 0 to 1
  PortTime:k = linseg:k(0, 0.001, 0.1)
  InGain = portk(InGain, PortTime)

  InL *= InGain
  InR *= InGain

  DlyTimL:k init 0.2                     // Time L, 0.01 to 5
  DlyTimR:k init 0.2                     // Time R, 0.01 to 5
  Link:k init 0                          // Link

  // code for linking delay time controls
  if Link == 1 then
  if changed:k(DlyTimL) == 1 then
  chnset DlyTimL, "DlyTimR"
  elseif changed:k(DlyTimR) == 1 then
  chnset DlyTimR, "DlyTimL"
  endif
  endif

  TimeScale:k init 1                     // Time scale, 0.01 to 1

  DecayTime:k init 10                    // Decay time, 0.001 to 60

  // calculate feedback ratio for chosen RT60 value (left channel)
  NumL:k = DecayTime / (DlyTimL * TimeScale)
  StepL:k = -60 / NumL
  FeedbackL:k = ampdbfs(StepL)

  // calculate feedback ratio for chosen RT60 value (right channel)
  NumR:k = DecayTime / (DlyTimR * TimeScale)
  StepR:k = -60 / NumR
  FeedbackR:k = ampdbfs(StepR)

  PanL:k init 0                          // Pan L, 0 to 1
  PanR:k init 1                          // Pan R, 0 to 1

  MaxDelay:i = 5

  kFFTsize:k init 2                      // FFT size, 1 to 4: 512 | 1024 | 2048 | 4096

  if changed:k(kFFTsize) == 1 then
  reinit RESTART
  endif
RESTART:

  iFFTsize:i = 2^(i(kFFTsize) + 8)

  overlap:i = iFFTsize / 8
  winsize:i = iFFTsize
  wintype:i = 0

  // call UDO
  OutL:a = pvsdelay(InL, DlyTimL * TimeScale, FeedbackL, MaxDelay, iFFTsize, overlap, winsize, wintype)
  OutR:a = pvsdelay(InR, DlyTimR * TimeScale, FeedbackR, MaxDelay, iFFTsize, overlap, winsize, wintype)

  rireturn

  // dry/wet control
  DryWet:k init 0.5                      // Dry/wet, 0 to 1
  Dry:k = limit:k((2 - DryWet * 2), 0, 1)
  Wet:k = limit:k((DryWet * 2), 0, 1)

  // send audio mix to outputs
  outs ((InL * Dry) + ((OutL * (1 - PanL) + OutR * (1 - PanR)) * Wet)) * 0.69, ((InR * Dry) + ((OutL * PanL + OutR * PanR) * Wet)) * 0.69

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
