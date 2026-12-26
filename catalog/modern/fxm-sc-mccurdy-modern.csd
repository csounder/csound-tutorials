<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-sc-mccurdy-modern.csd: A Tunnel or a Room
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp1@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0) // table for exp slider

opcode FilePlay2, aa, Skoo              // Credit to Joachim Heintz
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

instr 10                                // gui
  trig:k = metro(10)
  if (trig == 1) then
  gingain@global:k init 0.13            // Live gain, 0 to 1
  gfblvl@global:k init 0.7              // Feedback level, 0 to 1
  fco:k init 0.89965                    // Cut frequency, 0 to 1
  gfco@global:k = tablei:k(fco, gExp1, 1)

  gpitchm@global:k init 1               // Modulation, 0 to 20
  gmix@global:k init 0.5                // Mix, 0 to 1
  gamp@global:k init 0.6                // Amplitude, 0 to 1
  gskip@global:k init 0                 // Initial
  ginput@global:k init 0                // Input
  endif
endin

instr 1                                 // plays file and outputs global variables
  if ginput == 0 then                   // if file input is selected...
  Sfile:S = "808loop.wav"               // _Browse1
  gsigL@global:a, gsigR@global:a FilePlay2 Sfile, 1, 0, 1 // generate 2 audio signals from a sound file (note the use of global variables)
  else                                  // otherwise
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * gingain                // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * gingain                // SCALE USING 'Input Gain' SLIDER
  endif                                 // end of conditional branching
endin

instr 2
  denorm gsigL, gsigR                   // denormalize both channels of audio signal
  kSwitch:k = changed(gpitchm, gskip)   // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                     // IF kSwitch=1 THEN
  reinit UPDATE                         // begin a reinitialization pass from label 'update'
  endif                                 // end of conditional branching

UPDATE:                                 // a label
  rvbL:a, rvbR:a reverbsc gsigL, gsigR, gfblvl, gfco, sr, i(gpitchm), i(gskip)
  rireturn                              // return to performance time passes
  mixL:a = ntrpol:a(gsigL, rvbL, gmix)  // create a dry/wet mix between the dry and the reverberated signal
  mixR:a = ntrpol:a(gsigR, rvbR, gmix)  // create a dry/wet mix between the dry and the reverberated signal
  outs (mixL * gamp) * 2.3, (mixR * gamp) * 2.3
  clear gsigL, gsigR                    // clear global audio variables
endin

instr 11                                // init

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0.0 30  // GUI
i 2  0.0 30  // REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
i 11 0.0 0.1  // INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
