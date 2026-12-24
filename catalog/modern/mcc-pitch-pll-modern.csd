<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pitch-pll-modern.csd: A Phase-Locked Loop Follows
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// fltk interface code
// label  width | height | x | y

// switches                     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1         // On/Off

// value display boxes  label | width | height | x | y

// sliders                     min   | max | exp | type |  disp   | width | height | x  | y
gInGain@global:k init 1        // Input Gain, 0 to 5
gGateThresh@global:k init -20  // Gate Threshold, -90 to 0
gkd@global:k init 0.1          // Feedback, 0 to 1
gloopf@global:k init 20        // LPF CF: Freq. Range, 20 to 20000
gloopq@global:k init 1 / 3     // LPF Q: Rise Time of FO, 0.001 to 1
gklf@global:k init 20          // Lowest Frequency, 20 to 5000
gkhf@global:k init 1500        // Highest Frequency, 20 to 5000
gthresh@global:k init 0.001    // Threshold, 0.0001 to 0.1

// set initial values for sliders  value | handle

// switches                     on | off | type | width | height | x | y | opcode | ins | starttim | dur
gmeters@global:k init 1        // Meter On/Off
// value display boxes   label | width | height | x | y

// sliders                  min   | max | exp | type |  disp   | width | height | x  | y
gcps@global:k init 20          // CPS, 20 to 10000
glocks@global:k init 0         // Lock, 0 to 1

// set initial values for sliders  value | handle

// instructions and info panel                     width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gWave@global:i = ftgen(0, 0, 1024, 10, 1, 0.2, 0.15, 0.1, 0.2, 0.1, 0.05, 0.02, 0.01) // a rich tone - used by the pitch tracking synthesizer

instr 1
  if gOnOff=0 then             // if fltk on/off switch is off...
  turnoff                      // ...turn this instrument off immediately
  endif                        // end of this conditional branch
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  krms:k = rms(aL)             // create an RMS readings of audio signal
  kgate:k = (krms < gGateThresh ? 0 : 1) // if RMS reading drops below gate threshold, gate flips to zero, otherwise it is '1'
  agate:a = interp(kgate)
  aL = aL * agate              // apply gate to the audio signal
  acps:a, alock:a plltrack aL, gkd, gloopf, gloopq, gklf, gkhf, gthresh
  klock:k = downsamp(alock)    // downsample a-rate to k-rate
  Env:a = linsegr:a(0, 0.05, 1, 0.05, 0)
  aFollow:a = follow2(aL, 0.05, 0.05)
  sig:a = poscil:a(agate * aFollow * Env, acps, gWave) // create an audio oscillator (triangle wave) using scanned pitch and amplitude
  outall sig * 2.3             // send audio to output
  if gmeters == 1 then         // if display meters button is active...
  kmetro:k = metro(10)         // meters update trigger - 10 times a second
  kcps:k = downsamp(acps)      // downsample a-rate to k-rate

  endif                        // end of conditional branch
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
