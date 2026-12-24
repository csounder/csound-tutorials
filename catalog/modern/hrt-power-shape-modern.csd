<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-power-shape-modern.csd: Power Shape
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// table for exp slider
gExp50@global:i = ftgen(0, 0, 129, -25, 0, 0.0001, 128, 50.0)

opcode FilePlay2, aa, Skoo                     // Credit to Joachim Heintz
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

instr 1                                        // gui
  trig:k = metro(10)
  if (trig == 1) then
  gShapeAmount@global:k init 0.808             // Waveshaping_Amount
  OutputGain:k init 0.692                      // Output_Gain, 0 to 1
  gOutputGain@global:k = tablei:k(OutputGain, gExp50, 1)

  endif
endin

instr 2
  Sfile:S = "808loopMono.wav"                  // _Browse1
  ain:a, sigR:a FilePlay2 Sfile, 1, 0, 1
  fullscale:i = 1                              // define fullscale amplitude value
  aout:a = powershape(ain, gShapeAmount, fullscale) // create powershaped signal
  outs aout * gOutputGain, aout * gOutputGain  // SEND AUDIO TO OUTPUTS AND RESCALE USING gkOutputGain SLIDER VARIABLE
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
