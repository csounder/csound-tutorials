<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-fewer-bits-modern.csd: Bit Depth as a Slider
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

opcode FilePlay2, aa, Skoo              // Credit to Joachim Heintz
  // gives stereo output regardless your soundfile is mono or stereo
  Sfil:S, kspeed:k, iskip:i, iloop:i xin
  chn:i = filenchnls(Sfil)
  if chn == 1 then
  aL:a = diskin2:a(Sfil, kspeed, iskip, iloop)
  aL = aL * 32768
  aR:a = aL
  else
  aL, aR diskin2 Sfil, kspeed, iskip, iloop
  aL = aL * 32768
  aR = aR * 32768
  endif
  xout aL, aR
endop

instr 1                                 // gui
  trig:k = metro(10)
  if (trig == 1) then
  ginput@global:k init 1                // Input
  gbitdepth@global:k init 1.84          // Bit_Depth, 1 to 16

  Sdisp:S = sprintfk("%02d", gbitdepth)

  ggain@global:k init 0.392             // Output_Gain
  endif
endin

instr 2
  if ginput=0 then                      // CHECK STATUS OF gkinput
  Sfile1:S = "AndItsAll.wav"            // _Browse1
  asig:a, sigR:a FilePlay2 Sfile1, 1, 0, 1 // read in sound file from disk
  elseif ginput=1 then                  // CHECK STATUS OF gkinput
  Sfile2:S = "808loopMono.wav"          // _Browse2
  asig, sigR FilePlay2 Sfile2, 1, 0, 1  // read in sound file from disk
  elseif ginput=2 then                  // CHECK STATUS OF gkinput
  asig = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  asig = asig * 32768
  endif                                 // END OF if... BRANCHING

  values:k = pow:k(2, gbitdepth)        // RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
  k16bit:k = pow:k(2, 16)               // raises 2 to the power of 16
  ksig:k = downsamp(asig)               // CREATE A K-RATE VERSION OF asig
  ksig = int(ksig * (values / k16bit))  // QUANTISE ksig-
  ksig = ksig * (k16bit / values)       // -and rescale it to match the original amplitude
  asig = interp(ksig)                   // create an audio-rate version of the quantised signal
  outs (asig * ggain) / 8402, (asig * ggain) / 8402
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
