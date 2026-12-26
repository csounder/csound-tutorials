<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-distort-table-modern.csd: Distort with Any Table
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// waveshaping functions
gfn1@global:i = ftgen(1, 0, 128, 7, -1, 128, 1)     // sawtooth up
gfn2@global:i = ftgen(2, 0, 128, 10, 1)             // sine wave
gfn3@global:i = ftgen(3, 0, 128, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1) // odd partials
gfn4@global:i = ftgen(4, 0, 128, 21, 1)             // white noise
gfn5@global:i = ftgen(5, 0, 128, 9, 0.5, 1, 0)      // half sine
gfn6@global:i = ftgen(6, 0, 128, 7, 1, 64, 1, 0, -1, 64, -1) // square wave

// table for exp slider
gExp50@global:i = ftgen(0, 0, 129, -25, 0, 0.0001, 128, 50.0)
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 0.0001, 128, 20000.0)

opcode FilePlay2, aa, Skoo                          // Credit to Joachim Heintz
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

instr 1                                             // gui
  trig:k = metro(10)
  if (trig == 1) then
  gdist@global:k init 0.778                         // Distortion_Amount, 0 to 1
  khp:k init 0.586                                  // Half_Point, 0 to 1
  gkhp@global:k = tablei:k(khp, gExp20000, 1)

  outgain:k init 0.754                              // Output_Gain, 0 to 1
  goutgain@global:k = tablei:k(outgain, gExp50, 1)

  gkfn@global:k init 1                              // Function, 0 to 5: Sawtooth Up | Sine Tone | Odd Partials | Noise | Half Sine | Square Wave
  endif
endin

instr 2                                             // distort instrument
  Sfile:S = "808loopMono.wav"                       // _Browse1
  sig:a, sigR:a FilePlay2 Sfile, 1, 0, 1
  kSwitch:k = changed(gkhp, gkfn)                   // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                 // if a variable change indicator is received...
  reinit START                                      // ...begin a reinitialisation pass from label 'start'
  endif                                             // end of conditional branching
START:                                              // label
  ar:a = distort(sig, gdist, i(gkfn) + 1, i(gkhp))  // , istor]
  rireturn                                          // return to performance passes from initialisation pass
  outs (ar * goutgain) * 0.77, (ar * goutgain) * 0.77 // send audio to outputs and multiply by output gain fltk slider
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
