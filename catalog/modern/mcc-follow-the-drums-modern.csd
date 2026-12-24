<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-follow-the-drums-modern.csd: The Drums Move the Filter
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label    | width | height | x | y

// switches                           on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                  // On/Off

// width | height | x | y

// min   |  max   | exp | type |  disp       | width | height | x |  y
gatt@global:k init 0.001                // Envelope Follow Attack, 0.001 to 0.5
grel@global:k init 0.2                  // Envelope Follow Release, 0.001 to 0.5
gsensitivity@global:k init 10000        // Envelope Follow Sensitivity (Hz.), 1 to 20000
goffset@global:k init 100               // Filter Cutoff Offset (Hz.), 20 to 15000
gres@global:k init 0.5                  // Filter Resonance, 0 to 1
gspeed@global:k init 0.5                // File Playback Speed, 0.125 to 2
gmix@global:k init 1                    // Filter Dry/Wet Mix, 0 to 1
gamp@global:k init 1                    // Output Gain, 0 to 2
gingain@global:k init 0                 // Live Input Gain, 0 to 1
// general_text_settings   size | font |  align | red | green | blue

// flbutbank  type | numx | numy | width | height | x | y | opcode
ginput@global:k init 1
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  if gOnOff=0 then
  turnoff                               // turn this instrument off immediately
  endif
  if ginput=0 then                      // if input switch is set to 'live input' then...
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL
  aL = aL * gingain                     // scale live input with fltk slider
  aR = aR * gingain                     // scale live input with fltk slider
  elseif ginput=1 then                  // or else if input switch is set to 'sound file' then...
  // output  opcode  file_path |  speed  | inskip | LOOPING_0=OFF/1=on
  aL = diskin2:a("loop.wav", gspeed, 0, 1) // create an audio signal
  aR = aL                               // assign right channel to be the same as the left channel signal
  endif                                 // end of conditional branching
  porttime:k = linseg:k(0, 0.001, 0.02) // function that ramps up quickly from zero and levels off at 0.02
  offset:k = portk(goffset, porttime)   // APPLY PORTAMENTO SMOOTHING TO FLTK SLIDER VARIABLE koffset
  // left channel
  followL:a = follow2(aL, gatt, grel)   // create an envelope following signal from the audio signal
  cfL:a = limit:a((followL * gsensitivity) + offset, 20, sr / 2) // limit filter cutoff frequency variable to prevent values beyond the nyquist frequency being attempted
  filtL:a = moogvcf2(aL, cfL, gres)     // FILTER THE AUDIO SIGNAL USING THE moogvcf2 RESONANT LOWPASS FILTER
  mixL:a = ntrpol:a(aL, filtL, gmix)    // create a dry/wet mix between the original signal and the filtered signal
  // right channel
  followR:a = follow2(aR, gatt, grel)   // create an envelope following signal from the audio signal
  cfR:a = limit:a((followR * gsensitivity) + offset, 20, sr / 2) // limit filter cutoff frequency variable to prevent values beyond the nyquist frequency being attempted
  filtR:a = moogvcf2(aR, cfR, gres)     // FILTER THE AUDIO SIGNAL USING THE moogvcf2 RESONANT LOWPASS FILTER
  mixR:a = ntrpol:a(aR, filtR, gmix)    // create a dry/wet mix between the original signal and the filtered signal
  outs mixL * gamp, mixR * gamp         // send dry/wet mix to the speakers - rescale with gain control
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
