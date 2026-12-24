<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-bandpass-options-modern.csd: A Bandpass with Options
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label     | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                 // On/Off(MIDI)
gslope@global:k init 1                 // Slope: 24dB/48dB
gbalance@global:k init 1               // Balance On/Off

// value display boxes  label  | width | height | x | y

// min | max | exp | type |  disp  | width | height | x  | y
gspeed@global:k init 1
gkhp@global:k init 4                   // Balance Half Point (Hz), 1 to 20
gInGain@global:k init 0.5              // Live Input Gain, 0 to 1
gAtt@global:k init 0.05                // Attack Time, 0.05 to 10
gRel@global:k init 0.05                // Release, 0.05 to 10
ggain@global:k init 0.5                // Output Amplitude Scaling, 0 to 2
// number display boxes       width | height | x | y

// xy panels           minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x | y
gfreq@global:k init 900
gband@global:k init 1

// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes     type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// record output panel

// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0              // File Open
grecord@global:k init 0                // Record

grecL@global:a init 0                  // initialize record signal audio variable left channel (to zero / silence)
grecR@global:a init 0                  // initialize record signal audio variable left channel (to zero / silence)

// end of fltk interface code
gconcave@global:i = ftgen(0, 0, 1024, 16, 0, 1024, 4, 1) // concave curve used to rescale MIDI controller values
instr 1
  porttime:k = linseg:k(0, 0.001, 0.05) // create a variable function that rapidly ramps up to a set value
  MIDIActiveValue:i = 1                // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)        // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then       // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                              // turnoff this instrument immediately
  endif                                // end of this conditional branch
  if MIDIflag=1 then                   // if this is a MIDI activated note...
  freq:k = cps                         // map to MIDI note value to cutoff frequency
  else                                 // otherwise...
  freq = portk(gfreq, porttime)        // cutoff freq. is a smoothed version of fltk slider for cutoff frequency
  endif                                // end of this conditional branch
  band:k = portk(gband, porttime)      // smooth movement of slider variable
  speed:k = portk(gspeed, porttime)    // smooth movement of slider variable
  band = limit:k(band * freq, 0, 10000) // scale bandwidth according to cutoff frequency value - limit value to prevent filter 'explosion'
  kactive:k = active:k(p1)             // scan the number of instances of this instrument
  if ginput=0 then
  // outputs opcode file                   | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a diskin2 "SynthPad.wav", speed, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  elseif ginput=1 then
  // outputs opcode file                  | speed | inskip | looping (0=off 1=on)
  sigL, sigR diskin2 "Seashore.wav", speed, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else
  sigL = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR = sigL
  sigL = sigL * gInGain
  sigR = sigR * gInGain
  endif
  resL:a = butbp(sigL, freq, band, 0)  // filter each channel separately
  resR:a = butbp(sigR, freq, band, 0)  // filter each channel separately
  if gslope=1 then                     // if slope switch is on 48db per octave
  resL = butbp(resL, freq, band, 0)    // filter each channel separately
  resR = butbp(resR, freq, band, 0)    // filter each channel separately
  endif                                // end of this conditional branch
  if gbalance=1 then                   // if balancve switch is on
  trig:k = changed(gkhp)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:
  resL = balance(resL, sigL, i(gkhp))  // apply 'balance' dynamics processing
  resR = balance(resR, sigR, i(gkhp))  // apply 'balance' dynamics processing
  rireturn
  endif                                // end of this conditional branch
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  resL = resL * ggain * env            // scale audio signal with fltk gain slider and envelope
  resR = resR * ggain * env            // scale audio signal with fltk gain slider and envelope
  grecL = grecL + resL                 // add local audio to global record audio variable
  grecR = grecR + resR                 // add local audio to global record audio variable
  outs resL, resR                      // send audio to outputs
endin

instr 2                                // MIDI controller synchronisation
  // a macro is define to prevent code repetition

  // name  num  min    max    curve
  freq:k = ctrl7:k(1, 1, 0, 1, gconcave)
  trigfreq:k = changed(freq)
  if trigfreq=1 then
  gfreq = scale(freq, 15000, 20)
  endif                                // expand macro
  band:k = ctrl7:k(1, 2, 0, 1, gconcave)
  trigband:k = changed(band)
  if trigband=1 then
  gband = scale(band, 5, 0.01)
  endif                                // expand macro
  speed:k = ctrl7:k(1, 3, 0, 1, gconcave)
  trigspeed:k = changed(speed)
  if trigspeed=1 then
  gspeed = scale(speed, 2, 0.125)
  endif                                // expand macro
endin

instr 99                               // recording instrument
  if grecord=1 then                    // IF 'Record' switch is on...
  // OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
  endif
  clear grecL, grecR                   // clear global audio record variables
endin
</CsInstruments>
<CsScore>
i 2 0 36  // MIDI/FLTK SYNCHRONIZATION
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
