<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04b01-modern.csd: A Small Analog Synthesizer
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example written by Iain McCurdy

initc7 1, 1, 0.8           // set initial controller position

prealloc 1, 10

instr 1
  Num:i = notnum()         // read in midi note number
  iCF:i = ctrl7:i(1, 1, 0.1, 14) // read in midi controller 1

  // set up default p-field values for midi activated notes
  mididefault Num, p4      // pitch (note number)
  mididefault 0.3, p5      // amplitude 1
  mididefault 2, p6        // type 1
  mididefault 0.5, p7      // pulse width 1
  mididefault 0, p8        // octave disp. 1
  mididefault 0, p9        // tuning disp. 1
  mididefault 0.3, p10     // amplitude 2
  mididefault 1, p11       // type 2
  mididefault 0.5, p12     // pulse width 2
  mididefault -1, p13      // octave displacement 2
  mididefault 20, p14      // tuning disp. 2
  mididefault iCF, p15     // filter cutoff freq
  mididefault 0.01, p16    // filter env. attack time
  mididefault 1, p17       // filter env. decay time
  mididefault 0.01, p18    // filter env. sustain level
  mididefault 0.1, p19     // filter release time
  mididefault 0.3, p20     // filter resonance
  mididefault 0.01, p21    // amp. env. attack
  mididefault 0.1, p22     // amp. env. decay.
  mididefault 1, p23       // amp. env. sustain
  mididefault 0.01, p24    // amp. env. release

  // asign p-fields to variables
  CPS:i = cpsmidinn(p4)    // convert from note number to cps
  Amp1:k = p5
  Type1:i = p6
  PW1:k = p7
  Oct1:k = octave(p8)      // convert from octave displacement to multiplier
  Tune1:k = cent(p9)       // convert from cents displacement to multiplier
  Amp2:k = p10
  Type2:i = p11
  PW2:k = p12
  Oct2:k = octave(p13)
  Tune2:k = cent(p14)
  iCF = p15
  FAtt:i = p16
  FDec:i = p17
  FSus:i = p18
  FRel:i = p19
  Res:k = p20
  AAtt:i = p21
  ADec:i = p22
  ASus:i = p23
  ARel:i = p24

  // oscillator 1
  if Type1 == 1 || Type1 == 2 then // if type is sawtooth or square...
  Mode1:i = (Type1=1 ? 0 : 2) // ...derive vco2 'mode' from waveform type
  Sig1:a = vco2(Amp1, CPS * Oct1 * Tune1, Mode1, PW1) // VCO audio oscillator
  else                     // otherwise...
  Sig1 = noise(Amp1, 0.5)  // ...generate white noise
  endif

  // oscillator 2 - identical to oscillator 1
  if Type2 == 1 || Type2 == 2 then
  Mode2:i = (Type2=1 ? 0 : 2)
  Sig2:a = vco2(Amp2, CPS * Oct2 * Tune2, Mode2, PW2)
  else
  Sig2 = noise(Amp2, 0.5)
  endif

  // mix oscillators
  Mix:a = sum:a(Sig1, Sig2)
  // lowpass filter
  FiltEnv:k = expsegr:k(0.0001, FAtt, CPS * iCF, FDec, CPS * iCF * FSus, FRel, 0.0001)
  aOut:a = moogladder(Mix, FiltEnv, Res)

  // amplitude envelope
  AmpEnv:a = expsegr:a(0.0001, AAtt, 1, ADec, ASus, ARel, 0.0001)
  aOut = aOut * AmpEnv
  outs aOut, aOut
endin
</CsInstruments>
<CsScore>
// p4 = oscillator frequency
// oscillator 1
// p5 = amplitude
// p6 = type (1=sawtooth,2=square-PWM,3=noise)
// p7 = PWM (square wave only)
// p8 = octave displacement
// p9 = tuning displacement (cents)
// oscillator 2
// p10 = amplitude
// p11 = type (1=sawtooth,2=square-PWM,3=noise)
// p12 = pwm (square wave only)
// p13 = octave displacement
// p14 = tuning displacement (cents)
// global filter envelope
// p15 = cutoff
// p16 = attack time
// p17 = decay time
// p18 = sustain level (fraction of cutoff)
// p19 = release time
// p20 = resonance
// global amplitude envelope
// p21 = attack time
// p22 = decay time
// p23 = sustain level
// p24 = release time
//p1 p2 p3 p4 p5 p6 p7  p8 p9  p10 p11 p12 p13 p14 p15 p16 p17 p18  p19 p20 p21  p22 p23 p24
i 1  0  1  50 0  2  .5  0  -5  0   2   0.5 0   5   12  .01 2   .01  .1  0   .005 .01 1   .05
i 1  +  1  50 .2 2  .5  0  -5  .2  2   0.5 0   5   1   .01 1   .1   .1  .5  .005 .01 1   .05
i 1  +  1  50 .2 2  .5  0  -8  .2  2   0.5 0   8   3   .01 1   .1   .1  .5  .005 .01 1   .05
i 1  +  1  50 .2 2  .5  0  -8  .2  2   0.5 -1  8   7   .01 1   .1   .1  .5  .005 .01 1   .05
i 1  +  3  50 .2 1  .5  0  -10 .2  1   0.5 -2  10  40  .01 3   .001 .1  .5  .005 .01 1   .05
i 1  +  10 50 1  2  .01 -2 0   .2  3   0.5 0   0   40  5   5   .001 1.5 .1  .005 .01 1   .05
e
</CsScore>
</CsoundSynthesizer>
