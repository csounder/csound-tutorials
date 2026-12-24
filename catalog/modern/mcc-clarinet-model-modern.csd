<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-clarinet-model-modern.csd: A Clarinet
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 131072, 10, 1)  // SINE WAVE (USED FOR VIBRATO)

// fltk interface code
// label   | width | height | x | y

// buttons                                 on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1     // Blow / Off (MIDI)

// value display boxes label  | width | height | x |  y

// sliders                      min |   max  | exp | type |  disp    | width | height | x  | y
gamp@global:k init 0.3     // Amplitude, 0 to 1
gfreq@global:k init 750    // Frequency, 20 to 20000
gstiff@global:k init 0.3   // Reed Stiffness, -.44 to -.18
gngain@global:k init 0.1   // Noise Gain, 0 to 5
gatt@global:k init 0.03    // Attack Time (i-rate in seconds), 0 to 1
gdetk@global:k init 0.03   // Decay Time (i-rate in seconds), 0 to 1
gvibf@global:k init 5      // Vibrato Frequency, 0 to 30
gvibamp@global:k init 0.1  // Vibrato Amplitude, 0 to .3
gminfreq@global:k init 20  // Minimum Frequency (i-rate), 20 to 20000
// set initial values for sliders |value |handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1                    // MIDI activated instrument
  if p4 == 0 then          // sense fltk on/off switch
  turnoff                  // turnoff this instrument immediately
  endif
  oct:i = octmidinn(p4)    // read note values from MIDI input in the 'oct' format
  amp:i = p5 / 127         // amplitude is read from incoming MIDI note
  // kpres aftouch 1, 5  ;AFTERTOUCH CONTROL OF BOW PRESSURE
  // kpres ctrl7 1, 1, 1, 5 ;MOD. WHEEL CONTROL OF BOW PRESSURE
  // kpres = gkpres
  // pitch bend information is read
  SemitoneBendRange:i = 2  // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0               // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0            // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend)
  env:a = linsegr:a(1, 3600, 1, i(gdetk), 0) // THIS ENVELOPE, ALTHOUGH NOT USED AS A CONTROL SIGNAL FOR ANYTHING, SERVES TO KEEP THE INSTRUMENT RUNNING AFTER A NOTE OF HAS BEEN RECEIVED TO FACILITATE THE DECCAY TIME FOR wgclar
  ifn:i = 1                // waveform function table for the shape of the vibrato - should normally just be a sine wave or something similar
  kSwitch:k = changed(gminfreq, gatt, gdetk)
  if kSwitch=1 then        // if i-rate variable change trigger is '1'...
  reinit UPDATE            // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  // AN AUDIO SIGNAL IS CREATED USING THE wgclar OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED FROM K-RATE TO I-RATE SLIDERS
  clarinet:a = wgclar(gamp * amp, freq, gstiff, i(gatt), i(gdetk), gngain, gvibf, gvibamp, ifn, i(gminfreq))
  rireturn                 // return from reinitialisation pass to performance time passes
  outs (clarinet * env) * 5.1, (clarinet * env) * 5.1
endin

instr 2                    // fltk triggered instrument
  if gOnOff=0 then         // IF On/Off SWITCH IS SET TO 'OFF'...
  turnoff                  // turn this instrument off
  endif                    // end of conditional branching
  kSwitch:k = changed(gminfreq, gatt, gdetk)
  if kSwitch=1 then        // if i-rate variable change trigger is '1'...
  reinit UPDATE            // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  env:a = linsegr:a(1, 3600, 1, i(gdetk), 0) // THIS ENVELOPE, ALTHOUGH NOT USED AS A CONTROL SIGNAL FOR ANYTHING, SERVES TO KEEP THE INSTRUMENT RUNNING AFTER A NOTE OF HAS BEEN RECEIVED TO FACILITATE THE DECCAY TIME FOR wgclar
  ifn:i = 1                // waveform function table for the shape of the vibrato - should normally just be a sine wave or something similar
  // AN AUDIO SIGNAL IS CREATED USING THE wgclar OPCODE. NOTE THAT I-RATE VARIABLES MUST BE CONVERTED FROM K-RATE TO I-RATE SLIDERS
  clarinet:a = wgclar(gamp, gfreq, gstiff, i(gatt), i(gdetk), gngain, gvibf, gvibamp, ifn, i(gminfreq))
  rireturn                 // return from reinitialisation pass to performance time passes
  outs (clarinet * env) * 5.1, (clarinet * env) * 5.1
endin
</CsInstruments>
<CsScore>
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 2 0 14 0 0
</CsScore>
</CsoundSynthesizer>
