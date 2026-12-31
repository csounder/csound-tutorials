<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-clip-three-modern.csd: Three Ways to Clip
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.001, 128, 1.0) // table for exp slider
gExp1000@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 1000.0) // table for exp slider

opcode FilePlay2, aa, Skoo                  // Credit to Joachim Heintz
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

instr 1                                     // gui
  trig:k = metro(10)
  if (trig == 1) then
  klimit:k init 0.322                       // Limit, 0 to 1
  glimit@global:k = tablei:k(klimit, gExp1, 1)

  garg@global:k init 0.164                  // Clipping_Point
  postgain:k init 0.368                     // Post gain, 0 to 1
  gpostgain@global:k = tablei:k(postgain, gExp1000, 1)

  gmeth@global:k init 0                     // Method
  endif
endin

instr 2
  Sfile:S = "808loopMono.wav"               // _Browse1
  sig:a, sigR:a FilePlay2 Sfile, 1, 0, 1
  kSwitch:k = changed(glimit, gmeth, garg)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                         // if a variable change indicator is received...
  reinit START                              // ...begin a reinitialisation pass from label 'start'
  endif                                     // end of conditional branching
START:                                      // label
  res:a = clip(sig, i(gmeth), i(glimit), i(garg))
  rireturn                                  // return to performance passes from initialisation pass
  outs ((res * gpostgain) * 12)*0.2, ((res * gpostgain) * 12)*0.2
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
