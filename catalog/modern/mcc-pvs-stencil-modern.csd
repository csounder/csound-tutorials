<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-stencil-modern.csd: Mask One Sound with Another
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label        | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                        // On/Off

// value display boxes  label | width | height | x | y

// sliders       min | max | exp | type |     disp   | width | height | x  | y
ggain@global:k init 0                         // Gain, 0 to 1
glevel@global:k init 10                       // Level, 0 to 100
gDryWet@global:k init 1                       // Dry/Wet Mix, 0 to 1
gOutGain@global:k init 1                      // Output Gain, 0 to 2
// set initial values for valuators value | handle

// instructions and info panel                 width | height | x | y
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
// stencilling FFT analysis is stored in a GEN 43 function table (-ve GEN number so that post normalisation is skipped)
// table size shoudl be at least FFT_SIZE/2
gnoise@global:i = ftgen(0, 0, 131072, -43, "noise.pvx", 0)
instr 1
  if gOnOff=0 then                            // IF On/Off SWITCH IS SET TO 'Off'
  turnoff                                     // turn this instrument
  endif                                       // end of conditional branching
  sigin:a = diskin2:a("sample.wav", 1, 0, 1)  // create audio signal of audio sample to which stencilling will be applied
  fsigin:f = pvsanal(sigin, 1024, 256, 1024, 1) // analyse the audio signal that was created in instrument 1. output an f-signal.

  fres:f = pvstencil(fsigin, ggain, glevel, gnoise) // apply stencil gating
  aresyn:a = pvsynth(fres)                    // resynthesize the f-signal as an audio signal
  mix:a = ntrpol:a(sigin, aresyn, gDryWet)    // create a mix between the dry (unfiltered) and wet (filtered) sound
  outall mix * gOutGain                       // send the rescaled, resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
