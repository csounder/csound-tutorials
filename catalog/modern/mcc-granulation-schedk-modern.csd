<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-granulation-schedk-modern.csd: A Granulator from schedkwhen
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)  // THE SOUND FILE
Tab11@global:i = ftgen(11, 0, 512, 10, 1)  // SINE WAVE

// fltk interface code

// borders    type | font | size | width | height | x | y

// text boxes        type | font | size | width | height | x |  y

// colourize panels  red | green | blue |  handle

// buttons                                                on | off | type | width | height | x | y | opcode | i | starttim | dur | p4 | p5
gOnOff@global:k init 1                  // On/Off(MIDI)
gRvbOnOff@global:k init 1               // On/Off
gRMOnOff@global:k init 1                // On/Off
gBPFOnOff@global:k init 1               // On/Off
gFiltOnOff@global:k init 1              // On/Off

// valuator output display boxes    width | height |  x   | y

// sliders                    min   |   max   |   exp | type |   disp     | width | height |  x  | y
ggain@global:k init 0.3                 // Output amplitude, 0 to 1
gampdepth@global:k init 0               // Amplitude random offset, 0 to 1
gwidth@global:k init 0.25               // Random panning amount, 0 to .5
gptr@global:k init 0.5                  // Grain pointer: Pointer, 0 to 1
gptr_OS@global:k init 0.00263           // Grain pointer: Offset, 0 to .5
gLFOamp@global:k init 1                 // Grain pointer: Pointer LFO amplitude, 0 to 1
gLFOfrq@global:k init 0.0025            // Grain pointer: Pointer LFO frequency, .00001 to 1
gGPS@global:k init 100                  // Grain density and grain size: Grains per Second, 0.5 to 1000
ggap_OS@global:k init 0.838             // Grain density and grain size: Gap jitter, 0 to 2
gdurMin@global:k init 0.6               // , .003 to 1
gdurMax@global:k init 0.6               // Grain density and grain size: Duration, .003 to 1
gatt@global:k init 0.4                  // Grain envelope: Attack, .0001 to 0.999
gdec@global:k init 0.5                  // Grain envelope: Decay, .0001 to 0.999
gEnvType@global:k init 0                // Grain envelope: Envelope lin:exp, 0 to 1
goct@global:k init 0                    // Grain pitch: Pitch (oct), -3 to 3
grndoctavemin@global:k init -2          // , -3 to 3
grndoctavemax@global:k init 0           // Grain pitch: Random octave, -3 to 3
gpchosrange@global:k init 0             // Grain pitch: Pitch Offset Range (Octaves), 0 to 3
gRMmix@global:k init 0                  // Grain-by-grain ring modulation: Mix, 0 to 1
gRMfreqmin@global:k init 500            // , 1 to 10000
gRMfreqmax@global:k init 8000           // Grain-by-grain ring modulation: Random ring modulation frequency, 1 to 10000
gBPFmix@global:k init 0                 // Grain-by-grain band-pass filtering: Mix, 0 to 1
gBPFcutmin@global:k init 6              // , 4 to 14
gBPFcutmax@global:k init 14             // Grain-by-grain band-pass filtering: Cutoff, 4 to 14
gBPFbwmin@global:k init 0.005           // , 0.001 to 10
gBPFbwmax@global:k init 0.01            // Grain-by-grain band-pass filtering: Bandwidth, 0.001 to 30
gBPFgain@global:k init 19               // Grain-by-grain band-pass filtering: Gain, 0 to 30
gHPFcf@global:k init 20                 // Global filtering: Highpass cutoff, 20 to 20000
gLPFcf@global:k init 20000              // Global filtering: Lowpass cutoff, 20 to 20000
gRvbDryWet@global:k init 0.4            // Reverb: Mix, 0 to 1
gfblvl@global:k init 0.9                // Reverb: Size, 0 to 1
gfco@global:k init 10000                // Reverb: Cutoff, 20 to 20000
// set initial values for valuators

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0               // File open
grecord@global:k init 0                 // Record

gsendL@global:a init 0                  // initialize global audio variables used to send audio from grain rendering instrument
gsendR@global:a init 0                  // initialize global audio variables used to send audio from grain rendering instrument
gifn@global:i = 1                       // the function table number of the source sound file for granulation
instr 1                                 // grain triggering instrument (always on)
  MIDIActiveValue:i = 1                 // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)         // if fltk activated

  cps:i = (p4 > 0 ? cpsmidinn(p4) : 220) // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches
  if gOnOff=0 && MIDIflag=0 then        // sense fltk on/off switch & whether this is a MIDI note its status will be ignored
  turnoff                               // turnoff this instrument immediately
  endif                                 // endi of this conditional branch
  if MIDIflag=1 then                    // if this is a MIDI activated note...
  PitchRatio:i = cps / cpsoct(8)        // map to MIDI note value to pitch (convert to ratio: middle c is point of unison)
  else                                  // otherwise...
  PitchRatio = 1                        // pitch ratio is just 1
  endif                                 // end of this conditional branch
  porttime:i = 0.05                     // portamento time
  gporttime@global:k = linseg:k(0, 0.01, porttime, 1, porttime) // gkporttime WILL RAMP UP AND HOLD THE VALUE iporttime
  GPS:k = portk(gGPS, gporttime)        // apply portamento to grains-per-second variable
  ktrigger:k = metro(gGPS)              // create a metrical trigger (momentary 1s) using grains-per-second as a frequency control
  ptr:k = portk(gptr, gporttime)        // apply portamento to pointer variable
  kLFO:k = lfo:k((gLFOamp * 0.5), gLFOfrq, 1) // triangle waveform LFO to create an LFO pointer
  ptr = ptr + (kLFO + 0.5)              // add pointer variable to pointer LFO
  ptr = wrap:k(ptr, 0, 1)               // wrap out of range value for pointer between zero and 1
  gSampleLen@global:i = (nsamp(gifn)) / sr // derive sample length in seconds
  ptr = ptr * gSampleLen                // rescale pointer according to sample length
  // opcode   ktrigger, kmintime, kmaxnum, kinsnum, kwhen, kdur,  p4     p5
  schedkwhen ktrigger, 0, 0, 2, 0, 0, ptr, PitchRatio // trigger instr 2 according to trigger. send pointer value via p-field 4, send MIDI pitch ratio via p5
endin

instr 2                                 // schedkwhen triggered instrument. on for just an instance. this instrument defines grain duration, adds grain gap offset, and triggers the grain sounding instrument
  dur:i = random:i(i(gdurMin), i(gdurMax)) // derive a grain duration according to duration range settings
  gap_OS:i = random:i(0, i(ggap_OS))    // DERIVE A GRAIN GAP OFFSET ACCORDING TO FLTK VARIABLE "Grain Gap Offset"
  event_i "i", 3, gap_OS, dur, p4, p5   // trigger instrument 3 (grain sounding instrument). pass pointer value via p-field 4. grain gap offset is implemented using p2/'when' parameter field. send MIDI pitch ratio via p5
endin

instr 3                                 // grain sounding instrument
  width:i = i(gwidth)                   // DERIVE AN I-RATE VERSION OF gkwidth
  ampdepth:i = i(gampdepth)             // DERIVE AN I-RATE VERSION OF gkampdepth
  ptr_OS:i = i(gptr_OS)                 // DERIVE AN I-RATE VERSION OF gkptr_OS (POINTER OFFSET)
  oct_OS:i = random:i(-i(gpchosrange), i(gpchosrange)) // derive continuous transposition constant
  rndoctave:i = random:i(i(grndoctavemin), i(grndoctavemax)) // derive octave interval transposition constant
  pchrto:i = cpsoct(8 + int(rndoctave) + i(goct) + oct_OS) / cpsoct(8) // create a pitch ratio (to unison) constant combining all transposition constants
  pchrto = pchrto * p5                  // scale pitch ratio with p5 which, traced back through instr 2 to instr 1, is MIDI pitch ratio
  skip:i = p4 + rnd(ptr_OS)             // define 'in-skip' into the sound file (in seconds) from pointer value passed from caller instrument and random pointer offset
  att:i = i(gatt)                       // DERIVE AN I-RATE VERSION OF gkatt (ATTACK TIME)
  dec:i = i(gdec)                       // DERIVE AN I-RATE VERSION OF gkdec (DECAY TIME)
  if att + dec > 1 then                 // if attack time and decay time are greater than 1 then the values should be rescaled so that the sum is equal to 1
  att = att / (att + dec)               // RESCALE iatt
  dec = dec / (att + dec)               // RESCALE idec
  endif                                 // end of conditional branching
  envL:a = linseg:a(0, (att * p3), 1, ((1 - att - dec) * p3), 1, (dec * p3), 0) // define grain amplitude envelope (straight segments)
  envE:a = expsega(0.0001, (att * p3), 1, ((1 - att - dec) * p3), 1, (dec * p3), 0.0001) // define grain amplitude envelope (exponential segments)
  env:a = ntrpol:a(envL, envE, gEnvType) // create a resultant envelope that is a continuous morph between the straight and exponential versions above
  amp:i = (1 - rnd(ampdepth)) * i(ggain) // DERIVE AMPLITUDE FROM 'Gain' SLIDER AND FROM 'Random Amplitude Depth' SLIDER
  ipan:i = random:i(-width, width)      // DERIVE A PANNING POSITION FOR THIS GRAIN FROM 'Random Panning Amount' SLIDER
  ipan = ipan + 0.5                     // OFFSET ipan by +0.5
  ptr:a = line:a(skip, p3 / pchrto, skip + p3) // define a moving pointer function to read grain from function table containing source audio
  sig:a = tablei:a(ptr * sr, gifn)      // read audio from source sound function table. i.e. create grain
  // grain-by-grain ring modulation
  if gRMOnOff=1 then                    // if band-pass filtering on/off switch is on...
  RMfreq:i = random:i(i(gRMfreqmin), i(gRMfreqmax)) // define random ring modulation frequency
  noRM:a = a(1)                         // a-rate constant value of '1'
  mod:a = oscil:a(1, RMfreq, 11)        // create ring modulating oscilator
  mod = ntrpol:a(noRM, mod, gRMmix)     // create a mix between ring modulating oscilator and constant value '1'
  sig = sig * mod                       // ring modulate audio signal
  endif                                 // end of conditional branching
  // grain-by-grain band-pass filtering
  if gBPFOnOff=1 then                   // if band-pass filtering on/off switch is on...
  BPFcut:i = random:i(i(gBPFcutmin), i(gBPFcutmax)) // define random filter cutoff value (in oct format)
  BPFfrq:i = cpsoct(BPFcut)             // convert to CPS format
  BPFbw:i = random:i(i(gBPFbwmin), i(gBPFbwmax)) // define random bandwidth value
  aBPF:a = reson(sig, BPFfrq, BPFbw * BPFfrq, 1) // FILTER AUDIO USING reson OPCODE
  sig = ntrpol:a(sig, aBPF * i(gBPFgain), gBPFmix) // create mix between the filtered sound and the dry sound
  endif                                 // end of conditional branching
  sig = sig * env * amp                 // apply amplitude constant and grain envelope
  gsendL = gsendL + (sig * ipan)        // apply panning variable and create left channel accumulated output
  gsendR = gsendR + (sig * (1 - ipan))  // apply panning variable and create right channel accumulated output
endin

instr 4                                 // global processing of granular output & reverb instrument
  asigL:a = gsendL                      // read accumulated audio sent by grain rendering instrument and create a local audio variable output (this is to allow redefinition of the variable within the same line of code - not possible with global variables)
  asigR:a = gsendR                      // read accumulated audio sent by grain rendering instrument and create a local audio variable output (this is to allow redefinition of the variable within the same line of code - not possible with global variables)
  if gFiltOnOff=1 then                  // if global filtering on/off switch is on...
  HPFcf:k = portk(gHPFcf, gporttime)    // apply portamento to high-pass filter cutoff variable
  LPFcf:k = portk(gLPFcf, gporttime)    // apply portamento to low-pass filter cutoff variable
  asigL = buthp(asigL, HPFcf)           // apply high-pass filter to left channel audio...
  asigL = buthp(asigL, HPFcf)           // ...and again to sharpen cutoff slope
  asigR = buthp(asigR, HPFcf)           // apply high-pass filter to left channel audio...
  asigR = buthp(asigR, HPFcf)           // ...and again to sharpen cutoff slope
  asigL = butlp(asigL, LPFcf)           // apply low-pass filter to left channel audio...
  asigL = butlp(asigL, LPFcf)           // ...and again to sharpen cutoff slope
  asigR = butlp(asigR, LPFcf)           // apply low-pass filter to right channel audio...
  asigR = butlp(asigR, LPFcf)           // ...and again to sharpen cutoff slope
  endif                                 // end of conditional branching
  aSigL:a = asigL * (1 - gRvbDryWet)    // scale audio signal with fltk amplitude slider and grain cloud envelope
  aSigR:a = asigR * (1 - gRvbDryWet)    // scale audio signal with fltk amplitude slider and grain cloud envelope
  outs aSigL, aSigR                     // send audio to outputs
  if gRvbOnOff=1 then                   // if reverb on/off switch is on...
  denorm asigL, asigR                   // ...denormalize both channels of audio signal
  rvbL:a, rvbR:a reverbsc asigL * gRvbDryWet, asigR * gRvbDryWet, gfblvl, gfco // create reverberated signal (using udo defined above)
  outs rvbL, rvbR                       // send reverberated signal to audio outputs
  endif                                 // end of conditional branching
  clear gsendL, gsendR                  // zero global audio variables used to send accumulated grains
endin

instr 99                                // recording instrument
  if grecord=1 then                     // IF 'Record' switch is on...
  aL:a, aR:a monitor
  // OPCODE FILENAME                          | FORMAT | OUT1  | OUT2 etc...
  endif
endin
</CsInstruments>
<CsScore>
i 4 0 36  // GLOBAL PROCESSING OF GRANULAR OUTPUT & REVERB
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
