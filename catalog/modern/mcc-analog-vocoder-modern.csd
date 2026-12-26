<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-analog-vocoder-modern.csd: An Analogue Style Vocoder
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                    | width | height | x | y

// borders    type | font | size | width | height | x | y

// text boxes       type | font | size | width | height | x |  y

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gbase@global:k init 40                  // Base note, 24 to 80
gnum@global:k init 50                   // Number of bands, 1 to 100
g12_24@global:k init 24                 // Per octave, 12 to 24
// value_display_boxes    width | height | x | y

// general_text_settings   size | font |  align | red | green | blue

// button banks    type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gModIn@global:k init 0
gCarIn@global:k init 0
gSynType@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// sliders     min | max | exp | type |  disp | width | height | x | y
gkbw@global:k init 0.25                 // Bandwidth (octaves), 0.01 to 1
gincr@global:k init 1.5                 // Band Spacing (semitones), 1 to 12
gBPGain@global:k init 2                 // Bandpass filters gain, 0.1 to 50
gHPGain@global:k init 15                // Highpass filter gain, 0.1 to 50
gLPF@global:k init 5000                 // Lowpass, 40 to 10000
gres@global:k init 0                    // Resonance, 0 to 1

// set_initial_values  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
gCar@global:a init 0
opcode VocoderChannel(Mod:a, Car:a, base:i, ibw:i, incr:i, icount:i, num:i):a // mode udo (k-rate base frequency) - used for non-MIDI mode
  // name input variables
  mix:a init 0
  icf:i = cpsmidinn(base + (icount * incr)) // DERIVE FREQUENCY FOR *THIS* BANDPASS FILTER BASED ON BASE FREQUENCY AND FILTER NUMBER (icount)
  icount = icount + 1                   // increment counter in prepartion for next filter

  if icf > 15000 goto SKIP              // if filter frequency exceeds a sensible limit skip the creation of this filter and end recursion
  ModF:a = butbp(Mod, icf, ibw * icf)   // bandpass filter modulator
  if g12_24=24 then                     // if 24db per oct mode is chosen...
  ModF = butbp(ModF, icf, ibw * icf)    // ...bandpass filter again to sharpen cutoff slopes
  endif                                 // end of this conditional branch
  Env:a = follow2(ModF, 0.01, 0.01)     // follow the envelope of the filtered audio
  CarF:a = butbp(Car, icf, ibw * icf)   // bandpass filter carrier
  if g12_24=24 then                     // if 24 db per oct is chosen...
  CarF = butbp(CarF, icf, ibw * icf)    // ...bandpass filter again to sharpen cutoff slopes
  endif                                 // end of this conditional branch
  if icount < num then                  // if more filters still need to be created...
  mix = VocoderChannel(Mod, Car, base, ibw, incr, icount, num) // ...call udo again with incremented counter
  endif                                 // end of this conditional branch
SKIP:                                   // label
  xout CarF * Env + mix
endop                                   // end of udo
instr 1                                 // simple synth
  cps:i = cpsmidinn(p4)                 // read MIDI note in CPS format
  env:a = linsegr:a(0, 0.01, 1, 0.02, 0) // create a simple gate-type envelope
  if gSynType=0 then                    // if synth type chosen from button bank gui is sawtooth...
  a1:a = vco2(1, cps)                   // ...create a sawtooth wave tone
  elseif gSynType=1 then                // if synth type chosen from button bank gui is square...
  a1 = vco2(1, cps, 2, 0.5)             // ...create a square wave tone
  elseif gSynType=2 then                // if synth type chosen from button bank gui is pulse...
  a1 = vco2(1, cps, 2, 0.1)             // ...create a pulse wave tone
  else                                  // otherwise...
  a1 = pinkish(1)                       // ...create some pink noise
  endif                                 // end of this conditional branch
  gCar = gCar + (a1 * env)              // apply envelope
endin

instr 2
  trig:k = changed(gbase, gkbw, gnum, gincr) // if any of the input variable are changed generate a momentary '1' value (a bang in max-msp language)
  if trig=1 then                        // if a changed value trigger is received...
  reinit UPDATE                         // reinitialise this instrument from the label 'update'
  endif                                 // end of this conditional branch
UPDATE:                                 // label
  base:i = i(gbase)                     // create an initialisation time variable from fltk gui control
  num:i = i(gnum)                       // create an initialisation time variable from fltk gui control
  ibw:i = i(gkbw)                       // create an initialisation time variable from fltk gui control
  incr:i = i(gincr)                     // create an initialisation time variable from fltk gui control
  if gModIn=0 then                      // IF MODULATOR INPUT CHOSEN IS 'Vocal Sample'...
  Mod:a = diskin2:a("AndItsAll.wav", 1, 0, 1) // ...read in a sound file from hard disk
  elseif gModIn=1 then                  // IF MODULATOR INPUT CHOSEN IS 'Drum Loop'...
  Mod = diskin2:a("loop.wav", 1, 0, 1)  // ...read in a sound file from hard disk
  else                                  // otherwise...
  Mod = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  endif                                 // end of this conditional branch
  if gCarIn=0 then                      // IF 'Internal Synth' IS CHOSEN FOR CARRIER INPUT...
  Car:a = moogladder(gCar, gLPF, gres)  // ... use internal synth audio from instr 1 and apply a low pass filter
  else                                  // otherwise...
  Car = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  endif                                 // end of this conditional branch
  icount:i = 0                          // initialise the filter counter to zero
  mix:a = VocoderChannel(Mod, Car, base, ibw, incr, icount, num) // CALL 'VocoderChannel' UDO - (WILL RECURSE WITHIN THE UDO ITSELF FOR THEW REQUIRED NUMBER OF FILTERS
  // high-pass channel
  HPcf:i = cpsmidinn(base + (num * incr) + 1) // highpass filter cutoff (one increment above the highest bandpass filter)
  HPcf = limit:i(HPcf, 2000, 18000)     // limit the highpass filter to be within sensible limits

  ModHP:a = buthp(Mod, HPcf)            // highpass filter the modulator
  Env:a = follow2(ModHP, 0.01, 0.01)    // follow the highpass filtered modulator's amplitude envelope
  CarHP:a = buthp(Car, HPcf)            // highpass filter the carrier
  mix = (mix * gBPGain) + (CarHP * Env * gHPGain) // mix the highpass filtered carrier with the bandpass filters. apply the modulator's envelope.
  outs mix * 0.72, mix * 0.72           // send audio to the outputs
  clear gCar                            // clear the internal synth accumulating global variable, read for the next perf. pass
  rireturn                              // RETURN FROM REINITIALISATION PASS. (NOT REALLY NEED AS THE endin FULFILS THE SAME FUNCTION.)
endin
</CsInstruments>
<CsScore>
i 2 0 14  // VOCODER PLAYS FOR 1 HOUR
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
