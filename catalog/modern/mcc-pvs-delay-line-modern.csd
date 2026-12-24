<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-delay-line-modern.csd: A Delay Line for Spectra
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gMaxDelay@global:i = 4                    // maximum delay time

// fltk interface code

// label        | width | height | x | y

// on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // Input On/Off

// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
ginput@global:k init 0

// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// value_display_boxes     width | height | x | y

// sliders                    min   |       max      | exp | type |       disp    | width | height | x | y
gdlt@global:k init 0.5                    // Delay Time (sec), 0.001 to giMaxDelay-0.01
gmix@global:k init 0.5                    // Dry/Wet Mix, 0 to 1
gfeedamt@global:k init 0.7                // Feedback Ratio, 0 to 1
gamp@global:k init 0.7                    // Output Amplitude Rescaling, 0 to 1
gingain@global:k init 0                   // Live Input Gain, 0 to 1

// set_initial_values  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code

opcode pvsdelay(ain:a, DlyTim:k, FBamt:k, MaxDelay:i, FFTsize:i, overlap:i, winsize:i, wintype:i):a
  f_FB:f = pvsinit(FFTsize, overlap, winsize, wintype, 0) // initialise feedback fsig
  f_Dry:f = pvsanal(ain, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  f_Mix:f = pvsmix(f_Dry, f_FB)           // mix audio input with feedback signal
  buffer:i, time:k pvsbuffer f_Mix, MaxDelay // buffer fsig
  handle:k init buffer                    // initialise handle to buffer
  read:k = time - DlyTim                  // READ POINTER LAGS BEHIND WRITE POINTER BY gkdlt SECONDS
  f_Delay:f = pvsbufread(read, handle)    // read buffer
  f_FB = pvsgain(f_Delay, FBamt)          // create feedback f-signal for next pass
  aresyn:a = pvsynth(f_Delay)             // resynthesize the f-signal as an audio signal
  xout aresyn                             // send audio back to caller instrument
endop

instr 1                                   // plays file
  if gOnOff=0 then                        // sense fltk on/off switch
  turnoff                                 // turn this instrument off immediately
  endif
  if ginput == 0 then                     // IF INPUT '808loop.wav' IS SELECTED...
  gsigL@global:a, gsigR@global:a diskin2 "808loop.wav", 1, 0, 1 // generate 2 audio signals from a stereo sound file (note the use of global variables)
  else                                    // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                  // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                  // SCALE USING 'Input Gain' SLIDER
  endif                                   // end of conditional branching
endin

instr 2                                   // delay instrument
  // fft attributes
  FFTsize:i = 512
  overlap:i = 256
  winsize:i = 1024
  wintype:i = 1
  // send input audio to pvs_delay udo
  DlyL:a = pvsdelay(gsigL, gdlt, gfeedamt, gMaxDelay, FFTsize, overlap, winsize, wintype)
  DlyR:a = pvsdelay(gsigR, gdlt, gfeedamt, gMaxDelay, FFTsize, overlap, winsize, wintype)
  // create a wet/dry mix
  mixL:a = ntrpol:a(gsigL, DlyL, gmix)
  mixR:a = ntrpol:a(gsigR, DlyR, gmix)
  outs (mixL * gamp) * 2.2, (mixR * gamp) * 2.2

  clear gsigL, gsigR                      // clear the global audio send variables
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 2 0 -1  // INSTRUMENT 2 (DELAY INSTRUMENT) PLAYS A HELD NOTE

i 1 0 14
</CsScore>
</CsoundSynthesizer>
