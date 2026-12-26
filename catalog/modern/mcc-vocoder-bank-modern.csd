<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-vocoder-bank-modern.csd: A Vocoder with a Row of Bands
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gSyn@global:a init 0

opcode VocoderChannel(Mod:a, Car:a, steepness:k, base:i, ibw:i, incr:i, icount:i, num:i):a // mode udo
  // name input variables
  icf:i = cpsmidinn(base + (icount * incr)) // DERIVE FREQUENCY FOR *THIS* BANDPASS FILTER BASED ON BASE FREQUENCY AND FILTER NUMBER (icount)
  icount = icount + 1                 // increment counter in prepartion for next filter

  if icf > 15000 goto SKIP            // if filter frequency exceeds a sensible limit skip the creation of this filter and end recursion

  ModF:a = butbp(Mod, icf, ibw * icf) // bandpass filter modulator

  if steepness=2 then                 // if 24db per oct mode is chosen...
  ModF = butbp(ModF, icf, ibw * icf)  // ...bandpass filter again to sharpen cutoff slopes
  endif                               // end of this conditional branch
  Env:a = follow2(ModF, 0.05, 0.05)   // follow the envelope of the filtered audio

  CarF:a = butbp(Car, icf, ibw * icf) // bandpass filter carrier
  if steepness=2 then                 // if 24 db per oct is chosen...
  CarF = butbp(CarF, icf, ibw * icf)  // ...bandpass filter again to sharpen cutoff slopes
  endif                               // end of this conditional branch

  mix:a init 0                        // initialise mix variable containing all subsequent bands

  if icount < num then                // if more filters still need to be created...
  mix = VocoderChannel(Mod, Car, steepness, base, ibw, incr, icount, num) // ...call udo again with incremented counter
  endif                               // end of this conditional branch
SKIP:                                 // label
  xout mix + (CarF * Env)             // mix local band with subsequent bands generated via recursion
endop                                 // end of udo

instr 1                               // read in widgets
  gCarSource@global:k init 1          // Carrier source, 1 to 2: synth | external
  gbase@global:k init 40              // Base, 24 to 80
  gnum@global:k init 16               // Number, 1 to 100
  gkbw@global:k init 0.1              // B width, 0.01 to 1
  gincr@global:k init 5               // Spacing, 1 to 12
  gBPGain@global:k init 0.6           // Bandpass, 0 to 1
  gHPGain@global:k init 0.25          // Highpass, 0 to 1
  gsteepness@global:k init 2          // Steepness, 1 to 2: 12dB/oct | 24dB/oct
  gSynType@global:k init 1            // Synth type, 1 to 4: saw | square | pulse | noise
  ggate@global:k init 0               // Gate input
  glevel@global:k init 1              // Level, 0 to 5
endin

instr 2                               // simple synth
  cps:i = cpsmidinn(p4)               // read MIDI note in CPS format
  cps = cps * 0.5                     // transpose down and octave
  env:a = linsegr:a(0, 0.01, 1, 0.02, 0) // create a simple gate-type envelope

  if gSynType == 1 then               // if synth type chosen from button bank gui is sawtooth...
  a1:a = vco2(1, cps)                 // ...create a sawtooth wave tone
  a1 = tone(a1, 12000)                // lowpass filter the sound
  elseif gSynType=2 then              // if synth type chosen from button bank gui is square...
  a1 = vco2(1, cps, 2, 0.5)           // ...create a square wave tone
  a1 = tone(a1, 12000)                // lowpass filter the sound
  elseif gSynType=3 then              // if synth type chosen from button bank gui is pulse...
  a1 = vco2(1, cps, 2, 0.1)           // ...create a pulse wave tone
  a1 = tone(a1, 12000)                // lowpass filter the sound
  else                                // otherwise...
  a1 = pinkish(10)                    // ...create some pink noise
  a1 = butbp(a1, cps, cps)            // bandpass filter the sound. bandwidth = 1 octave. narrow bandwidth if you want more of a sense of pitch in the noise signal.
  endif                               // end of this conditional branch
  gSyn = gSyn + (a1 * env)            // apply envelope
endin

instr 3
  trig:k = changed(gbase, gkbw, gnum, gincr) // if any of the input variable are changed generate a momentary '1' value (a bang in max-msp language)
  if trig=1 then                      // if a changed value trigger is received...
  reinit UPDATE                       // reinitialise this instrument from the label 'update'
  endif                               // end of this conditional branch
UPDATE:                               // label
  base:i = i(gbase)                   // create an initialisation time variable from fltk gui control
  num:i = i(gnum)                     // create an initialisation time variable from fltk gui control
  ibw:i = i(gkbw)                     // create an initialisation time variable from fltk gui control
  incr:i = i(gincr)                   // create an initialisation time variable from fltk gui control

  Mod:a = diskin2:a("fox.wav", 1, 0, 1) // the live input

  // gate modulator signal
  if ggate == 1 then                  // IF 'Gate Modulator' SWITCH IS ON....
  krms:k = rms(Mod)                   // scan RMS of modualtor signal
  kgate:k = (krms < 0.05 ? 0 : 1)     // if RMS of modulator signal is below a threshold, gate will be closed (zero) otherwise it will be open ('1'). lower the threshold if the gate is cutting out too much desired signal, raise it if too much extraneous noise is entering the output signal.
  kgate = port(kgate, 0.01)           // damp the opening and closing of the gate slightly
  agate:a = interp(kgate)             // interpolate gate value and create an a-rate version
  Mod = Mod * agate                   // apply the gate to the modulator signal
  endif

  if gCarSource == 1 then             // if 'synth' is chosen as carrier source...
  Car:a = gSyn                        // ...assign synth signal from instr 2 as carrier signal
  else                                // otherwise...
  Car = diskin2:a("fox.wav", 1, 0, 1) // the live input
  endif

  icount:i = 0                        // initialise the filter counter to zero
  mix:a = VocoderChannel(Mod, Car, gsteepness, base, ibw, incr, icount, num) // CALL 'VocoderChannel' UDO - (WILL RECURSE WITHIN THE UDO ITSELF FOR THEW REQUIRED NUMBER OF FILTERS

  // high-pass channel
  HPcf:i = cpsmidinn(base + (num * incr) + 1) // highpass filter cutoff (one increment above the highest bandpass filter)
  HPcf = limit:i(HPcf, 2000, 18000)   // limit the highpass filter to be within sensible limits

  ModHP:a = buthp(Mod, HPcf)          // highpass filter the modulator
  Env:a = follow2(ModHP, 0.01, 0.01)  // follow the highpass filtered modulator's amplitude envelope
  CarHP:a = buthp(Car, HPcf)          // highpass filter the carrier
  mix = ((mix * gBPGain * 5) + (CarHP * Env * gHPGain * 3)) * glevel // mix the highpass filtered carrier with the bandpass filters. apply the modulator's envelope.

  outs mix * 3.4, mix * 3.4           // send audio to the outputs
  clear gSyn                          // clear the internal synth accumulating global variable, read for the next perf. pass
  rireturn                            // RETURN FROM REINITIALISATION PASS. (NOT REALLY NEED AS THE endin FULFILS THE SAME FUNCTION.)
endin
</CsInstruments>
<CsScore>
i 1 0 36  // READ IN WIDGETS
i 3 0 36  // VOCODER
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
