<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-fm-envelopes-modern.csd: FM with Envelopes and Presets
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 129, 10, 1)

// fltk interface code
// label                        | width | height | x | y

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gFLTK_MIDI@global:k init 0
// text boxes     type | font | size | width | height | x | y

// BUTTONS       ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR  | p4(CarRatio) | p5(ModRatio) | p6(BasFrq) | p7(index) | p8(NdxAtt) | p9(NdxDec) | p10(NdxSlev) | p11(NdxRel) | p12(NdxDel | p13(AmpAtt) | p14(AmpDec) | p15(AmpSlev) | p16(AmpRel) | p17(AmpDel)
gMetalPlate@global:k init 0  // Metal plate
gClarinet@global:k init 0    // Clarinet
gTrumpet@global:k init 0     // Trumpet
gBassoon@global:k init 0     // Bassoon
// general_text_settings  size | font | align | red | green | blue

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |   disp     | width | height | x | y
gbasefreq@global:k init 325  // Base frequency, 20 to 20000
gindex@global:k init 5       // Modulator: Modulation index, 0 to 20
gCarAmp@global:k init 0.2    // Carrier: Amplitude, 0 to 1
// knobs        min  | max | exp | type | disp | width | x | y
gndxatt@global:k init 0.005  // Envelope: Attack, .005 to 8
gndxdec@global:k init 3      // Envelope: Decay, 0 to 15
gndxslev@global:k init 0     // Envelope: Sustain, 0 to 1
gndxrel@global:k init 0.5    // Envelope: Release, 0 to 15
gndxdel@global:k init 0      // Delay: Delay, 0 to 8
gampatt@global:k init 0.005  // Envelope 2: Attack, .005 to 8
gampdec@global:k init 7      // Envelope 2: Decay, 0 to 15
gampslev@global:k init 0     // Envelope 2: Sustain, 0 to 1
gamprel@global:k init 0.5    // Envelope 2: Release, 0 to 15
gampdel@global:k init 0      // Delay: Delay 2, 0 to 8
// value boxes         min | max | step | type | width | height | x  | y
gCarRatio@global:k init 1    // , .125 to 8
gModRatio@global:k init 1.377 // , .125 to 8
// text boxes          type | font | size | width | height | x | y

// set initial values

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                      // MIDI input instrument
  if gFLTK_MIDI=1 then       // if fltk/midi switch is set to 'fltk'...
  turnoff                    // turn this instrument off
  endif                      // end of conditional branching
  cps:i = cpsmidinn(p4)      // read cycles per second value from MIDI input
  amp:i = 1 * p5 / 127       // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp // activate a sub-instrument
  outs outL * 0.99, outR * 0.99 // send audio to speakers
endin

instr 2                      // FM instrument
  active1:k = active:k(1)    // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gFLTK_MIDI=0 && active1=0 then // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                    // turn this instrument
  endif                      // end of conditional branching
  if gFLTK_MIDI=1 then       // if fltk/midi switch is set to 'fltk'...
  CarAmp:k = gCarAmp         // SET kamp TO FLTK SLIDER VALUE gkamp
  basefreq:k = gbasefreq     // SET FUNDEMENTAL TO FLTK SLIDER gkfund
  else                       // otherwise...
  basefreq = p4              // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  CarAmp = p5 * gCarAmp      // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  endif                      // end of conditional branching
  ndxenv:k = madsr:k(i(gndxatt), i(gndxdec), i(gndxslev) + 0.0000001, i(gndxrel), i(gndxdel)) // line segment envelope with MIDI release mechanism
  peakdeviation:k = basefreq * gindex * ndxenv
  Modulator:a = oscili:a(peakdeviation, basefreq * gModRatio, 1)
  ampenv:k = mxadsr:k(i(gampatt), i(gampdec), i(gampslev) + 0.0000001, i(gamprel), i(gampdel)) // exponential envelope with MIDI release mechanism
  Carrier:a = oscili:a(CarAmp * ampenv, (basefreq * gCarRatio) + Modulator, 1)
  outs Carrier * 0.99, Carrier * 0.99
endin

instr 3                      // preset
  // opcode  trigger | value | destination_handle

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
