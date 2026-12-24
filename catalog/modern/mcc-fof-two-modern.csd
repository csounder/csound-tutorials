<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fof-two-modern.csd: FOF2: Grains That Slide
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label  | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                    // On/Off

// number display boxes   width | height | x | y

// sliders              min |  max | exp | type |  disp   | width | height | x   | y
gamp@global:k init 0.05                   // Amplitude, 0 to 1
goct@global:k init 0.5
gband@global:k init 5.4                   // Bandwidth, 0 to 100
gdur@global:k init 0.13                   // Duration, 0.017 to 1
gris@global:k init 0.003                  // Rise Time, 0.001 to 0.05
gdec@global:k init 0.007                  // Decay Time, 0.001 to 0.05
gphs@global:k init 0                      // Phase, 0 to 1
ggliss@global:k init 3
// number display boxes   width | height | x | y

// xy panels         minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x | y
gfund@global:k init 14
gform@global:k init 277

// initialisation of sliders value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 4096, 10, 1) // sine wave
gfile@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)
gexp@global:i = ftgen(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5) // exponential curve
// initialize MIDI controllers

instr 1
  iporttime:i = 0.2                       // create a variable that will be used for portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime) // create a variable that will be used for portamento time
  gliss:k = portk(ggliss, kporttime)      // apply portamento smoothing to fltk slider parameter
  MIDIActiveValue:i = 1                   // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)           // if fltk activated
  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220)  // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then          // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                                 // turnoff this instrument immediately
  endif
  if MIDIflag=1 then                      // if this is a MIDI activated note and MIDI-to-density switch is on...
  fund:k = cps                            // map to MIDI note value to density
  else                                    // otherwise...
  fund = portk(gfund, kporttime)          // use the fltk slider value
  endif                                   // end of this conditional branch
  amp:k = portk(gamp, kporttime)          // apply portamento to selected fltk slider variable and create new non-global variables to be used by the FOF opcode
  form:k = portk(gform, kporttime)        // apply portamento to selected fltk slider variable and create new non-global variables to be used by the FOF opcode
  olaps:i = 500                           // maximum allowed number of grain overlaps (the best idea is to simply overestimate this value)
  fna:i = gsine                           // waveform used by the grains (normally a sine wave)
  fnb:i = gexp                            // waveform used in the design of the exponential attack and decay of the grains
  totdur:i = 3600                         // total duration of the FOF note. in non-realtime this will be p3. in realtime overestimate this value, in this case 1 hour - performance can still be interrupted prematurely
  // the FOF2 opcode:
  sig:a = fof2(gamp, fund, form, goct, gband, gris, gdur, gdec, olaps, fna, fnb, totdur, gphs, gliss)
  env:a = linsegr:a(1, 0.1, 0)
  outs (sig * env) * 15, (sig * env) * 15 // OUTPUT OF fof OPCODE IS SENT TO THE OUTPUTS
endin

instr 2                                   // update fltk sliders from MIDI controller values
  // MIDI controller synchronisation

  // name    num min max
  gliss:k = ctrl7:k(1, 1, 0, 1)
  triggliss:k = changed(gliss)
  gliss = scale(gliss, 5, -5)
  oct:k = ctrl7:k(1, 2, 0, 1)
  trigoct:k = changed(oct)
  oct = scale(oct, 8, 0)
endin
</CsInstruments>
<CsScore>
i 2 0 36  // UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
