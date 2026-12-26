<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pm-four-modern.csd: Phase Modulation: A Chain of Four
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label                                                       | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                        // On/Off(MIDI)

// value display boxes     width | height | x |  y

// sliders                    min  |   max | exp | type |   disp     | width | height | x | y
gbasefreq@global:k init 40                    // Base frequency, 20 to 20000
gindex1@global:k init 0.2                     // Modulator: Modulation index 1, 0 to 10
gindex2@global:k init 0.1                     // Modulator: Modulation index 2, 0 to 10
gindex3@global:k init 0.1                     // Modulator: Modulation index 3, 0 to 10
gCarAmp@global:k init 0.1                     // Carrier amplitude, 0 to 1
gChoDep@global:k init 0.003                   // Chorus: Depth, 0 to 0.1
gChoRte@global:k init 1                       // Chorus: Rate, 0 to 10
gChoMix@global:k init 0.5                     // Chorus: Dry/wet mix, 0 to 1

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// value input boxes       min | max | step | type | width | height | x  | y
gModRatio1@global:k init 7                    // M1, .125 to 32
gModRatio2@global:k init 11                   // M2, .125 to 32
gModRatio3@global:k init 13                   // M3, .125 to 32
gCarRatio@global:k init 1                     // C, .125 to 32

// text boxes        type | font | size | width | height | x | y
// ih    FLbox   ":",      1,      5,     14,     5,    15,    248,  272
// ih    FLbox   "Carrier Frequency",    1,      5,     12,    90,    15,    170,  300
// ih    FLbox   "Modulator Frequency",    1,      5,     12,    90,    15,    245,  300

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

gsine@global:i = ftgen(0, 0, 65537, 10, 1)    // A SINE WAVE THAT CAN BE REFERENCED BY THE GLOBAL VARIABLE 'gisine'
zakinit 2, 2

instr 1                                       // MIDI input instrument
  if p4 == 0 then                             // if fltk/midi switch is set to 'fltk'...
  turnoff                                     // turn this instrument off
  endif                                       // end of conditional branching
  cps:i = cpsmidinn(p4)                       // read cycles per second value from MIDI input
  amp:i = p5 / 127                            // read in a note velocity value from the MIDI input
  // P1 | P4 | P5
  outL:a, outR:a subinstr 2, cps, amp         // activate a sub-instrument
  outs outL, outR                             // send audio to speakers
endin

instr 2                                       // FM instrument
  active1:k = active:k(1)                     // sense number of active instances of instrument 1 (i.e. MIDI activated instrument)
  if gOnOff=0 && active1=0 then               // if fltk/midi switch is set to 'midi' and no MIDI notes are active...
  turnoff                                     // turn this instrument
  endif                                       // end of conditional branching
  if p4 == 0 then                             // if fltk/midi switch is set to 'fltk'...
  CarAmp:k = gCarAmp                          // SET kamp TO FLTK SLIDER VALUE gkamp
  basefreq:k = gbasefreq                      // SET FUNDEMENTAL TO FLTK SLIDER gkfund
  index1:k = gindex1                          // SET INDEX TO FLTK SLIDER gkindex
  index2:k = gindex2                          // SET INDEX TO FLTK SLIDER gkindex
  index3:k = gindex3                          // SET INDEX TO FLTK SLIDER gkindex
  else                                        // otherwise...
  basefreq = p4                               // set fundemental to received p4 received from instr 1. i.e. MIDI pitch
  CarAmp = p5 * gCarAmp                       // SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY FLTK SLIDER gkamp.
  index1 = p5 * gindex1                       // SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
  index2 = p5 * gindex2                       // SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
  index3 = p5 * gindex3                       // SET INDEX TO FLTK SLIDER gkindex MULTIPLIED BY AMPLITUDE VALUES RECEIVED FROM CALLING INSTRUMENT
  endif                                       // end of conditional branching

  iporttime:i = 0.05                          // portamento function (will be used to smooth parameter moved by fltk widgets)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento function (will be used to smooth parameter moved by fltk widgets)

  index1 = portk(index1, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex'
  index2 = portk(index2, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex'
  index3 = portk(index3, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kindex'
  basefreq = portk(basefreq, kporttime)       // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kbasefreq'
  CarAmp = portk(CarAmp, kporttime)           // APPLY SMOOTHING PORTAMENTO TO THE VARIABLE 'kCarAmp'

  ModPhase1:a = phasor:a(basefreq * gModRatio1) // create a moving phase value that will be used to read create modulator 1
  Modulator1:a = tablei:a(ModPhase1, gsine, 1, 0, 1) // modulator 1 is created
  Modulator1 = Modulator1 * index1            // modulator 1 amplitude rescaled

  ModPhase2:a = phasor:a(basefreq * gModRatio2) // create a moving phase value that will be used to read create modulator 2
  ModPhase2 = ModPhase2 + Modulator1          // modulator 1 signal is added to modulator 2 phase variable
  Modulator2:a = tablei:a(ModPhase2, gsine, 1, 0, 1) // modulator 2 oscillator is created
  Modulator2 = Modulator2 * index2            // modulator 2 amplitude rescaled

  ModPhase3:a = phasor:a(basefreq * gModRatio3) // create a moving phase value that will be used to read create modulator 3
  ModPhase3 = ModPhase3 + Modulator2          // modulator 2 signal is added to modulator 3 phase variable
  Modulator3:a = tablei:a(ModPhase3, gsine, 1, 0, 1) // modulator 3 oscillator is created
  Modulator3 = Modulator3 * index3            // modulator 3 amplitude rescaled

  CarrPhase:a = phasor:a(basefreq * gCarRatio) // create a moving phase value that will be used to read create the carrier
  CarrPhase = CarrPhase + Modulator3          // modulator 3 signal is added to carrier phase variable
  Carrier:a = tablei:a(CarrPhase, gsine, 1, 0, 1) // carrier oscillator is created
  AntiClick:a = linsegr:a(0, 0.001, 1, 0.01, 0) // anti click envelope
  Carrier = Carrier * CarAmp * AntiClick      // carrier amplitude is rescaled

  zawm Carrier, 1
endin

instr 3                                       // chorus
  iporttime:i = 0.05                          // define a ramping up variable that will be used for portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // define a ramping up variable that will be used for portamento time
  ChoDep:k = portk(gChoDep, kporttime)        // APPLY PORTAMENTO SMOOTHING TO SLIDER VARIABLE gkChoDep
  ain:a = zar(1)                              // read audio from ZAK channel 1
  chooffset:i = 0.001                         // offset time for chorusing delay
  chodepth:a = interp(ChoDep)                 // CONVERT kChoDep TO A-RATE
  chofrq:k = randomi:k(-gChoRte, gChoRte, 1)  // CREATE CHORUS RATE VARIABLE AS RANDOMLY MOVING VARIABLE THE RANGE OF WHICH IS DEFINED BY SLIDER 'Chorus Rate'
  dlt:a = oscili:a(ChoDep * 0.5, chofrq * gChoRte, gsine) // create delay time variable
  dlt = dlt + (chodepth * 0.5) + chooffset    // offset delay time variable

  maxdlt:i = 1                                // define maximum delay time
  buffer:a delayr 1                           // set up delay buffer
  tap:a = deltap3(dlt)                        // read a delay tap from the buffer
  delayw ain                                  // write audio into buffer
  zawm tap, 2                                 // mix chorused tones into ZAK channel 2
endin

instr 4                                       // audio output
  dry:a = zar(1)                              // read dry signal from ZAK channel 1
  cho:a = zar(2)                              // read chorused audio from ZAK channel 2
  mix:a = ntrpol:a(dry, cho, gChoMix)         // mix dry and chorused and audio
  outs mix, mix                               // send audio to outputs
  zacl 0, 2                                   // clear ZAK variables
endin
</CsInstruments>
<CsScore>
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 3 0 36  // CHORUS VOICES
i 4 0 36  // AUDIO OUTPUT
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
