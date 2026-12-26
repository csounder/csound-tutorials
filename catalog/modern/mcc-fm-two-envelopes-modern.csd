<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-two-envelopes-modern.csd: FM: Two Modulators with Envelopes
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, 10, 1)  // A SINE WAVE

// fltk interface code
// label                        | width | height | x | y

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gFLTK_MIDI@global:k init 0
// text boxes     type | font | size | width | height | x | y

// general_text_settings  size | font | align | red | green | blue

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |   disp     | width | height | x | y
gbasefreq@global:k init 325                     // Base frequency, 20 to 20000
gindex@global:k init 5                          // Modulator: Modulation index 1, 0 to 20
gindex2@global:k init 0.702                     // Modulator: Modulation index 2, 0 to 20
gCarAmp@global:k init 0.61                      // Carrier: Amplitude, 0 to 30000
// knobs        min  | max | exp | type |  disp    | width | x  | y
gndxatt@global:k init 0.002                     // Envelope: Attack, .001 to 8
gndxdec@global:k init 3                         // Envelope: Decay, 0 to 15
gndxslev@global:k init 0                        // Envelope: Sustain, 0 to 1
gndxrel@global:k init 0.5                       // Envelope: Release, 0 to 15
gndxdel@global:k init 0                         // Delay: Delay, 0 to 8
gndxatt2@global:k init 0.002                    // Envelope 2: Attack, .001 to 8
gndxdec2@global:k init 3                        // Envelope 2: Decay, 0 to 15
gndxslev2@global:k init 0                       // Envelope 2: Sustain, 0 to 1
gndxrel2@global:k init 0.5                      // Envelope 2: Release, 0 to 15
gndxdel2@global:k init 0                        // Delay: Delay 2, 0 to 8
gampatt@global:k init 0.002                     // Envelope 3: Attack, .001 to 8
gampdec@global:k init 7                         // Envelope 3: Decay, 0 to 15
gampslev@global:k init 0                        // Envelope 3: Sustain, 0 to 1
gamprel@global:k init 0.5                       // Envelope 3: Release, 0 to 15
gampdel@global:k init 0                         // Delay: Delay 3, 0 to 8
// value boxes         min | max | step | type | width | height | x  | y
gCarRatio@global:k init 1                       // , .125 to 8
gModRatio@global:k init 1.377                   // , .125 to 8
gModRatio2@global:k init 1.3853                 // , .125 to 8
// text boxes          type | font | size | width | height | x | y

// set initial values   value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

instr 1                                         // MIDI input instrument
  if gFLTK_MIDI=1 then                          // if fltk/midi switch is set to 'fltk'...
  turnoff                                       // turn this instrument off
  endif                                         // end of conditional branching
  cps:i = cpsmidinn(p4)                         // read cycles per second value from MIDI input
  amp:i = 1 * p5 / 127                          // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp           // activate a sub-instrument
  outs outL, outR                               // send audio to speakers
endin

instr 2                                         // FM instrument
  active1:k = active:k(1)                       // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gFLTK_MIDI=0 && active1=0 then             // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                                       // turn this instrument
  endif                                         // end of conditional branching
  if gFLTK_MIDI=1 then                          // if fltk/midi switch is set to 'fltk'...
  basefreq:k = gbasefreq                        // SET kbasefreq (BASE FREQUENCY) TO SLIDER VARIABLE gkbasefreq
  CarAmp:k = gCarAmp                            // SET kCarAmp (CARRIER AMPLITUDE) TO SLIDER VARIABLE gkCarAmp
  else                                          // otherwise...
  basefreq = p4                                 // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  CarAmp = p5 * gCarAmp                         // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  endif                                         // end of conditional branching
  ndxenv:k = madsr:k(i(gndxatt), i(gndxdec), i(gndxslev) + 0.0000001, i(gndxrel), i(gndxdel)) // line segment envelope with MIDI release mechanism
  ndxenv2:k = madsr:k(i(gndxatt2), i(gndxdec2), i(gndxslev2) + 0.0000001, i(gndxrel2), i(gndxdel2)) // line segment envelope with MIDI release mechanism
  peakdeviation:k = basefreq * gindex * ndxenv  // derive peak deviation for modulator 1
  peakdeviation2:k = basefreq * gindex2 * ndxenv2 // derive peak deviation for modulator 1
  Modulator:a = oscili:a(peakdeviation, basefreq * gModRatio, 1) // create modulator 1
  Modulator2:a = oscili:a(peakdeviation2, basefreq * gModRatio2, 1) // create modulator 2
  ampenv:a = mxadsr:a(i(gampatt), i(gampdec), i(gampslev) + 0.0000001, i(gamprel), i(gampdel)) // exponential segment envelope with MIDI release mechanism
  Carrier:a = oscili:a(CarAmp * ampenv, (basefreq * gCarRatio) + Modulator + Modulator2, 1) // create carrier (add modulator outputs to frequency input)
  outs Carrier, Carrier                         // send audio to outputs
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
