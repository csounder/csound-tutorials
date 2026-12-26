<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-stuck-buffer-modern.csd: A Computer That Hangs
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gbufferL@global:i = ftgen(0, 0, 131072, 2, 0) // buffer tables
gbufferR@global:i = ftgen(0, 0, 131072, 2, 0)

instr 1

  // aInL,aInR diskin "ClassicalGuitar.wav",1,0,1 ; for testing
  // aL diskin "MFEM.wav",1,0,1 ; for testing
  // aR = aL
  InL:a = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  InR:a = InL

  porttime:k = linseg:k(0, 0.01, 0.05)    // portamento time
  thresh:k = 0.4                          // Threshold, 0 to 1
  hold:k init 0                           // Hold
  thresh += hold                          // add hold value to threshold value
  FreqMin:k init 0.5                      // Frequency minimum, 0.1 to 100
  FreqMax:k init 4                        // Frequency maximum, 0.1 to 100
  SizeMin:k = 10                          // Size minimum, 2 to 16
  SizeMax:k = 14                          // Size maximum, 2 to 16
  integer:k init 0                        // Integerise
  TransMin:k = 0                          // Transposition minimum, -7 to 7
  TransMax:k = 0                          // Transposition maximum, -7 to 7
  kinterp:k init 2                        // Interpolation, 1 to 3: No Interp. | Linear | Cubic
  PanWidth:k init 0                       // Width, 0 to 1
  mix:k init 0.5                          // Mix, 0 to 1
  level:k init 1                          // Level, 0 to 1

  wet:k = limit:k(mix * 2, 0, 1)
  dry:k = limit:k(2 - (mix * 2), 0, 1)

  SizeMin = portk(SizeMin, porttime)      // smooth changes to widgets
  SizeMax = portk(SizeMax, porttime)
  TransMin = portk(TransMin, porttime)
  TransMax = portk(TransMax, porttime)

  rate:k = randomh:k(FreqMin, FreqMax, 1) // rate of generation of random values
  TestVal:k = randomh:k(0, 1, rate)       // generate a random value for testing

  trig:k = trigger(TestVal, thresh, 1)    // if we are exiting a stuck buffer event, generate a trigger (i.e. new buffer sizes are only generated when a stuck buffer becomes unstuck)
  size:k = trandom(trig, SizeMin, SizeMax) // generate a new buffer size when a stuck buffer unsticks

  kpan:k = trandom(trig, 0.5 - (PanWidth * 0.5), 0.5 + (PanWidth * 0.5)) // generate a random pan value when triggered
  trans:k = trandom(trig, TransMin, TransMax) // generate a random transposition value when triggered

  if integer == 1 then                    // if 'INTEGERISE' is on...
  kfrac:k = frac(SizeMin)                 // remember fractional value of Size.Min.
  size = int(size) + kfrac
  trans = int(trans)
  endif

  size = limit:k(size, SizeMin, SizeMax)  // limit buffer size value
  if kinterp == 1 then
  size = int(2^size)                      // create power of two value (integer)
  else
  size = 2^size                           // create power of two value
  endif

  trans = limit:k(trans, TransMin, TransMax) // limit transposition

  // write to buffer

  if TestVal >= thresh then               // normal
  PhsFrq:k = sr / size
  else
  PhsFrq = (sr * octave(trans)) / size
  endif

  phsr:a = phasor:a(PhsFrq)               // create a moving phasor
  phsr = phsr * size                      // rescale scope of phasor according to buffer size

  if TestVal >= thresh then               // normal
  tablew InL, phsr, gbufferL              // write to buffer
  tablew InR, phsr, gbufferR
  else                                    // stuck buffer
  if kinterp == 1 then                    // choose interpolation method:
  aL:a = table:a(phsr, gbufferL)          // none
  aR:a = table:a(phsr, gbufferR)
  elseif kinterp == 2 then                // linear
  aL = tablei:a(phsr, gbufferL)
  aR = tablei:a(phsr, gbufferR)
  else                                    // cubic
  aL = table3:a(phsr, gbufferL)
  aR = table3:a(phsr, gbufferR)
  endif
  aL = aL * kpan * wet                    // pan audio
  aR = aR * (1 - kpan) * wet
  endif

  aL = sum:a(aL * wet, InL * dry)
  aR = sum:a(aR * wet, InR * dry)

  outs (aL * level) * 0.82, (aR * level) * 0.82
  aL = 0
  aR = 0

endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
