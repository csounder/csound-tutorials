<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-dam-zones-modern.csd: Two Ratios, One Threshold
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// tables for exp slider
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.001, 128, 1.0)
gExp100@global:i = ftgen(0, 0, 129, -25, 0, 0.01, 128, 100.0)
gExp32768@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 32768.0)

opcode FilePlay2, aa, Skoo  // Credit to Joachim Heintz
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

instr 10                    // gui
  trig:k = metro(10)
  if (trig == 1) then
  threshold:k init 0.51     // Threshold, 0 to 1
  gthreshold@global:k = tablei:k(threshold, gExp32768, 1)

  comp1:k init 0.5          // Compression up, 0 to 1
  gcomp1@global:k = tablei:k(comp1, gExp100, 1)

  comp2:k init 0.5          // Compression low, 0 to 1
  gcomp2@global:k = tablei:k(comp2, gExp100, 1)

  rtime:k init 0            // Rise, 0 to 1
  grtime@global:k = tablei:k(rtime, gExp1, 1)

  ftime:k init 0.334        // Fall, 0 to 1
  gftime@global:k = tablei:k(ftime, gExp1, 1)

  kgain:k init 0.498        // Gain, 0 to 1
  ggain@global:k = tablei:k(kgain, gExp100, 1)

  gInGain@global:k init 0.307 // Live_Gain
  ginput@global:k init 1    // Input
  endif
endin

instr 1
  Sfile_new:S = strcpy("")  // init to empty string
  Sfile:S = "808loop.wav"   // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)

  if file != 0 then         // if a bang had been generated in the line above
  reinit NEW_FILE           // reinitialize from label 'new_file'
  endif

  if ginput=0 then
  SigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  SigR:a = SigL
  SigL = SigL * gInGain
  SigR = SigR * gInGain
  else
NEW_FILE:
  SigL, SigR FilePlay2 Sfile, 1, 0, 1
  rireturn
  endif

  trig:k = changed(gcomp1, gcomp2, grtime, gftime)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:
  CompL:a = dam(SigL, gthreshold, i(gcomp1), i(gcomp2), i(grtime), i(gftime))
  CompR:a = dam(SigR, gthreshold, i(gcomp1), i(gcomp2), i(grtime), i(gftime))
  rireturn
  outs (CompL * ggain) * 0.87, (CompR * ggain) * 0.87
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 36  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
