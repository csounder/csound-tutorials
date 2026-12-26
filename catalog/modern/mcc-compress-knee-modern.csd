<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-compress-knee-modern.csd: A Compressor with a Soft Knee
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// tables for exp slider
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 0.001, 128, 1.0)
gExp2@global:i = ftgen(0, 0, 129, -25, 0, 0.001, 128, 2.0)
gExp100@global:i = ftgen(0, 0, 129, -25, 0, 0.125, 128, 100.0)

opcode FilePlay2, aa, Skoo   // Credit to Joachim Heintz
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

instr 10                     // gui
  trig:k = metro(10)
  if (trig == 1) then
  gInGain@global:k init 0.5  // Live_Gain, 0 to 1
  gDetGain@global:k init 0   // Detect: Signal gain, 0 to 1
  gthresh@global:k init 0    // Noise gate threshold, 0 to 120
  gloknee@global:k init 48   // Low knee break point, 0 to 100
  ghiknee@global:k init 60   // High knee break point, 0 to 100
  ratio:k init 0.552         // Ratio, 0 to 1
  gratio@global:k = tablei:k(ratio, gExp100, 1)

  att:k init 0.222           // Attack time, 0 to 1
  gatt@global:k = tablei:k(att, gExp1, 1)

  rel:k init 0.666           // Release time, 0 to 1
  grel@global:k = tablei:k(rel, gExp1, 1)

  glook@global:k init 0.1    // Look ahead time, 0 to 1
  kgain:k init 0.964         // Make up gain, 0 to 1
  ggain@global:k = tablei:k(kgain, gExp2, 1)

  ginput@global:k init 1     // Input: Input, 0 to 1: Live Input | Audio File
  gdetect@global:k init 1    // Detect: Detect, 0 to 1: Live Input | Audio File
  endif
endin

instr 1
  Sfile1_new:S = strcpy("")  // init to empty string
  Sfile1:S = "SynthPad.wav"  // _Browse1
  Sfile1_old:S = strcpyk(Sfile1_new)
  Sfile1_new = strcpyk(Sfile1)
  file1:k = strcmpk(Sfile1_new, Sfile1_old)

  if file1 != 0 then         // if a bang had been generated in the line above
  reinit NEW_FILE1           // reinitialize from label 'NEW_FILE1'
  endif

  Sfile2_new:S = strcpy("")  // init to empty string
  Sfile2:S = "808loop.wav"   // _Browse2
  Sfile2_old:S = strcpyk(Sfile2_new)
  Sfile2_new = strcpyk(Sfile2)
  file2:k = strcmpk(Sfile2_new, Sfile2_old)

  if file2 != 0 then         // if a bang had been generated in the line above
  reinit NEW_FILE2           // reinitialize from label 'NEW_FILE2'
  endif

  if ginput=0 then
  asigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  asigR:a = asigL
  asigL = asigL * gInGain
  asigR = asigR * gInGain
  else
NEW_FILE1:
  asigL, asigR FilePlay2 Sfile1, 1, 0, 1
  rireturn
  endif

  if gdetect=0 then
  csigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  csigR:a = csigL
  csigL = csigL * gInGain
  csigR = csigR * gInGain
  else
NEW_FILE2:
  csigL, csigR FilePlay2 Sfile2, 1, 0, 1
  rireturn
  endif

  trig:k = changed(glook)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:
  // ar   compress  aasig, acsig,  kthresh,  kloknee,  khiknee,  kratio,  katt,  krel, ilook
  CompL:a = compress(asigL, csigL, gthresh, gloknee, ghiknee, gratio, gatt, grel, i(glook))
  CompR:a = compress(asigR, csigR, gthresh, gloknee, ghiknee, gratio, gatt, grel, i(glook))
  rireturn
  outs (CompL * ggain) + (csigL * gDetGain), (CompR * ggain) + (csigR * gDetGain)
endin

instr 2                      // presets

endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 36  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
