<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-fold-back-modern.csd: Fold
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// table for exp slider
gExp1024@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 1024.0)

opcode FilePlay2, aa, Skoo             // Credit to Joachim Heintz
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

instr 1                                // gui
  trig:k = metro(10)
  if (trig == 1) then
  incr:k init 0.24                     // Foldover, 0 to 1
  gincr@global:k = tablei:k(incr, gExp1024, 1)

  ggain@global:k init 0.62             // Output_Gain
  ginput@global:k init 1               // Input
  endif
endin

instr 2
  if ginput=0 then                     // CHECK STATUS OF gkinput
  Sfile1:S = "AndItsAll.wav"           // _Browse1
  sig:a, sigR:a FilePlay2 Sfile1, 1, 0, 1 // read in sound file from disk
  elseif ginput=1 then                 // CHECK STATUS OF gkinput
  Sfile2:S = "808loopMono.wav"         // _Browse2
  sig, sigR FilePlay2 Sfile2, 1, 0, 1  // read in sound file from disk
  elseif ginput=2 then                 // CHECK STATUS OF gkinput
  sig = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  endif                                // END OF if... BRANCHING
  afold:a = fold(sig, gincr)           // apply sampling rate foldover
  outs afold * ggain, afold * ggain    // SEND AUDIO TO OUTPUTS AND RESCALE USING gkgain SLIDER VARIABLE
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
