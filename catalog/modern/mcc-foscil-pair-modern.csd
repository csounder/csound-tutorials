<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-foscil-pair-modern.csd: foscil and foscili
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label             | width | height | x | y

// buttons      on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                         // On/Off(MIDI)

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// value display boxes   label  | width | height | x | y

// sliders                    min   |  max  | exp | type |  disp | width | height | x  |  y
gamp@global:k init 0.2                         // Amplitude, 0 to 1
gcps@global:k init 200                         // Base Frequency, 20 to 20000
gndx@global:k init 5                           // Index, 0 to 20

// value boxes         min | max | step | type | width | height | x  | y
gcar@global:k init 1                           // , .125 to 8
gmod@global:k init 1                           // , .125 to 8

// text boxes          type | font | size | width | height | x | y

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
gopcode@global:k init 1

// general_text_settings   size | font |  align | red | green | blue

// text boxes       type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 64, 10, 1)        // sine wave function table (size:64 for non-interpolating opcodes)
gsinei@global:i = ftgen(0, 0, 65, 10, 1)       // sine wave function table (size:65 for interpolating opcodes)

instr 1                                        // MIDI input instrument
  if p4 == 0 then                              // if fltk/midi switch is set to 'fltk'...
  turnoff                                      // turn this instrument off
  endif                                        // end of conditional branching
  cps:i = cpsmidinn(p4)                        // read cycles per second value from MIDI input
  amp:i = p5 / 127                             // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp          // activate a sub-instrument
  outs outL * 4.3, outR * 4.3                  // send audio to speakers
endin

instr 2                                        // foscil/foscili instrument
  active1:k = active:k(1)                      // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gOnOff=0 && active1=0 then                // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                                      // turn this instrument
  endif                                        // end of conditional branching
  if p4 == 0 then                              // if fltk/midi switch is set to 'fltk'...
  amp:k = gamp                                 // SET kamp TO FLTK SLIDER VALUE gkamp
  cps:k = gcps                                 // SET FUNDEMENTAL TO FLTK SLIDER gkcps
  ndx:k = gndx                                 // SET INDEX TO FLTK SLIDER gkndx
  else                                         // otherwise...
  cps = p4                                     // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  amp = p5 * gamp                              // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  ndx = p5 * gndx                              // SET INDEX TO FLTK SLIDER gkndx MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
  endif                                        // end of conditional branching

  iporttime:i = 0.05                           // portamento function (will be used to smooth parameter moved by fltk widgets)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento function (will be used to smooth parameter moved by fltk widgets)

  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope

  ndx = portk(ndx, kporttime)                  // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kndx'
  cps = portk(cps, kporttime)                  // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kcps'
  amp = portk(amp, kporttime)                  // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kamp'
  AntiClick = linsegr:a(0, 0.001, 1, 0.01, 0)  // anti click envelope

  // select the approriate FM opcode according to the setting of the 'type' tick box selecter
  if gopcode == 0 then                         // if first tick box is selected...
  // foscil
  res:a = foscil(amp, cps, gcar, gmod, ndx, gsine) // FM synthesis using foscil
  elseif gopcode == 1 then                     // if second tick box is selected...
  // foscili
  res = foscili(amp, cps, gcar, gmod, ndx, gsinei) // FM synthesis using foscili
  elseif gopcode == 2 then                     // if third tick box is selected...
  // ;first principles
  // FM synthesis from first principles
  peakdeviation:k = cps * ndx                  // calcualate the peak deviation of the modulator from the values given for base frequency and the index of modulation
  // output  opcode amplitude         |     frequency                  | function_table
  mod:a = oscili:a(peakdeviation, cps * gmod, gsinei) // define the modulator waveform
  res = oscili:a(amp, (cps * gcar) + mod, gsinei) // define the carrier waveform (note how its frequency is modulated (through addition) by the audio output of the modulator waveform)
  // PM
  // aModPhase phasor kcps * gkmod  ;CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE MODULATOR
  // aModulator tablei aModPhase,gisinei,1,0,1 ;MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
  // aModulator = aModulator * kndx  ;MODULATOR RESCALED
  // aCarrPhase phasor kcps * gkcar  ;CREATE A MOVING PHASE VALUE THAT WILL BE USED TO READ CREATE THE CARRIER
  // aCarrPhase = aCarrPhase + aModulator  ;MODULATOR SIGNAL IS ADDED TO CARRIER PHASE VARIABLE
  // aCarrier tablei aCarrPhase,gisinei,1,0,1  ;MODULATOR OSCILLATOR IS CREATED. NOTE THAT FEEDBACK SIGNAL IS ADDED TO THE POINTER VARIABLE
  // ares = aCarrier*kamp  ;CARRIER AMPLITUDE IS RESCALED
  endif                                        // end of conditional branching
  outs (res * AntiClick) * 4.3, (res * AntiClick) * 4.3 // send audio to outputs
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
