<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-moog-ladder-keys-modern.csd: moogladder on the Keyboard
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label       | width | height | x | y

// create a fltk virtual keyboard within this window

// TEXT BOXES - blank out top part of virtual keyboard
// type | font | size | width | height | x | y

// value display boxes   label  | width | height | x | y

// knobs      min | max | exp | type |   disp    | width | x | y
gkcf@global:k init 500                    // Cutoff, 20 to 20000
gres@global:k init 0.5                    // Resonance, 0 to 1
gvol@global:k init 0.5                    // Volume, 0 to 1

// switches                          on | off | type | width | height | x | y | opcode | ins | starttim | idur
gKybdTrack@global:k init 1

// text boxes      type | font | size | width | height | x | y

// text boxes     type | font | size | width | height | x | y

// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// flbutbank  type | numx | numy | width | height | x | y | iopcode | p1 | p2 | p3
gwaveform@global:k init 0

// GENERAL_TEXT_SETTINGS   isize, ifont, ialign, ired, igreen, iblue

// set initial values of fltk valuators
// value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
instr 1
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005) // create a variable function that rapidly ramps up to a set value
  cps:i = cpsmidinn(p4)                   // read oscillator frequency from midi input
  kcf:k = portk(gkcf, porttime)           // smooth movement of slider variable
  if gwaveform == 0 then
  sig:a = vco2(0.5, cps, 0)               // generate a sawtooth waveform
  elseif gwaveform == 1 then
  sig = vco2(0.5, cps, 2, 0.5)            // generate a square waveform
  else
  sig = pinkish(0.5)
  endif
  if gKybdTrack == 1 then                 // if keyboard tracking switch is on...
  ratio:k = kcf / 20                      // derive cutoff frequency as a ratio with minimum frequency
  kcf = limit:k(cps * ratio, 20, sr / 2)  // derive cutoff frequency from this ratio and and note played
  endif
  res:a = moogladder(sig, kcf, gres)
  env:a = linsegr:a(-70, 0.01, 0, 0.01, -70)
  outall (res * ampdb(env) * gvol) * 5.9  // FILTER OUTPUT IS SENT TO THE AUDIO OUTPUTS AND RESCALED USING gkgain SLIDER VARIABLE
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
