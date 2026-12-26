<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-centroid-modern.csd: How Bright Is It?
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label      | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                   // On/Off
gmeters@global:k init 1                  // Meters On/Off

// value display boxes  label | width | height | x | y

// sliders        min   | max | exp | type |     disp      | width | height | x  | y
gGateThresh@global:k init 0.02           // Gate threshold, 0.001 to 0.1
gInGain@global:k init 1                  // Input gain, 0 to 3
gSmooth@global:k init 0.05               // Smoothing, 0 to 0.5
gcent@global:k init 50                   // Center output, 50 to 1000
gOutGain@global:k init 0.7               // Output gain, 0 to 1
// set initial values for valuators value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gWave@global:i = ftgen(0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, 0.01) // a rich tone - used by the pitch tracking synthesizer
instr 1
  if gOnOff=0 then                       // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                // turn this instrument
  endif                                  // end of conditional branching
  sig:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  krms:k = rms(sig)
  kgate:k init 1
  kgate = krms < gGateThresh ? 0 : 1
  agate:a = interp(kgate)
  sig = sig * agate
  fsig:f = pvsanal(sig * gInGain, 1024, 256, 1024, 1) // analyse the audio signal. output an f-signal.
  kcent:k = pvscent:k(fsig)              // analyse the fsig
  porttime:k = linseg:k(0, 0.001, 1)
  kcent = portk(kcent, porttime * gSmooth)
  // meters
  if gmeters == 1 then
  kmetro:k = metro(16)
  if kmetro == 1 then
  endif
  endif
  aFollow:a = follow2(sig, 0.05, 0.05)
  aout:a = poscil:a(aFollow, kcent, gWave)
  outall (aout * gOutGain) * 3.3         // send the rescaled, resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
