<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-babo-room-modern.csd: babo: The Shape of the Room
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode FilePlay2, aa, Skoo    // Credit to Joachim Heintz
  // gives stereo output regardless your soundfile is mono or stereo
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  chn:i = filenchnls(Sfil)
  if chn == 1 then
  aL:a = diskin2:a(Sfil, kspeed, iskip, iloop)
  aR:a = aL
  else
  aL, aR diskin2 Sfil, kspeed, iskip, iloop
  endif
  xout aL, aR
endop

instr 10                      // gui
  trig:k = metro(10)
  if (trig == 1) then
  gingain@global:k init 0.092 // LiveGain, 0 to 1
  gmix@global:k init 0.5      // Dry/wet mix, 0 to 1
  gkrx@global:k init 5        // Room size: X, 0.1 to 20
  gkry@global:k init 6        // Room size: Y, 0.1 to 20
  gkrz@global:k init 4        // Room size: Z, 0.1 to 20
  gsrcx@global:k init 0.5     // Source location: X, 0 to 1
  gsrcy@global:k init 0.5     // Source location: Y, 0 to 1
  gsrcz@global:k init 0.5     // Source location: Z, 0 to 1
  gdiff@global:k init 1       // High frequency diffusion, 0 to 1

  ginput@global:k init 0      // Input
  endif
endin

instr 1                       // plays file and outputs global variables

  if ginput == 0 then         // if file input is selected...
  Sfile:S = "808loop.wav"     // _Browse1
  gsigL@global:a, gsigR@global:a FilePlay2 Sfile, 1, 0, 1 // generate 2 audio signals from a sound file (note the use of global variables)
  else                        // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * gingain      // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain      // SCALE USING 'Input Gain' SLIDER
  endif                       // end of conditional branching
endin

instr 2                       // reverb - always on
  kSwitch:k = changed(gkrx, gkry, gkrz, gsrcx, gsrcy, gsrcz, gdiff) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then           // IF kSwitch=1 THEN
  reinit UPDATE               // begin a reinitialization pass from label 'update'
  endif                       // end of conditional branching
UPDATE:                       // a label
  irx:i = i(gkrx)             // create i-rate variables from k-rate variables
  iry:i = i(gkry)             // create i-rate variables from k-rate variables
  irz:i = i(gkrz)             // create i-rate variables from k-rate variables
  srcx:k init i(gsrcx) * irx  // the actual location of the source sound is defined relative to the size of the room
  srcy:k init i(gsrcy) * iry  // the actual location of the source sound is defined relative to the size of the room
  srcz:k init i(gsrcz) * irz  // the actual location of the source sound is defined relative to the size of the room
  idiff:i = i(gdiff)          // create i-rate variables from k-rate variables

  RvbL:a, RvbR:a babo (gsigL + gsigR) * 0.3, srcx, srcy, srcz, irx, iry, irz, idiff
  rireturn                    // return to performance time passes
  outs (RvbL * gmix) + (gsigL * (1 - gmix)), (RvbR * gmix) + (gsigR * (1 - gmix)) // create the wet dry mix at the outputs
  clear gsigL, gsigR          // clear global audio variables
endin

instr 11                      // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 36  // GUI
i 2  0.5 36  // REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 11 0.0 0.1  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
