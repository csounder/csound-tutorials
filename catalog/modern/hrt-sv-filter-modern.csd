<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-sv-filter-modern.csd: State Variable Filter
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// tables for exp slider
gExp500@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 500.0)
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0)

opcode FilePlay2, aa, Skoo                                // Credit to Joachim Heintz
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

instr 1                                                   // gui
  trig:k = metro(10)
  if (trig == 1) then

  Sfile_new:S = strcpy("")                                // init to empty string

  kcf:k init 0.27                                         // Filter cutoff, 0 to 1
  gkcf@global:k = tablei:k(kcf, gExp20000, 1)

  kq:k init 0.552                                         // Q, 0 to 1
  gkq@global:k = tablei:k(kq, gExp500, 1)

  gLowGain@global:k init 0.764                            // Filter output gains: Low, 0 to 1
  gHighGain@global:k init 0.93                            // High
  gBandGain@global:k init 0.274                           // Filter output gains: Band, 0 to 1
  gGlobalGain@global:k init 0.27                          // Global amplitude rescale, 0 to 1

  gscl@global:k init 0                                    // Scaling

  gSfile@global:S = "Seashore.wav"                        // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  gfile@global:k = strcmpk(Sfile_new, Sfile_old)
  endif
endin

instr 2
  porttime:k = linseg:k(0, 0.001, 0.005, 1, 0.005)        // create a variable function that rapidly ramps up to a set value
  kcf:k = portk(gkcf, porttime)                           // smooth movement of slider variable

  New_file:k = changed(gfile)                             // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then                                      // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                                         // begin a reinitialisation pass from label 'start'
  endif
NEW_FILE:
  // outputs  opcode file  | speed | inskip | looping (0=off 1=on)
  sigL:a, sigR:a FilePlay2 gSfile, 1, 0, 1                // generate 2 audio signals from a stereo sound file
  rireturn                                                // return from reinitialisation pass to performance time passes

  kSwitch:k = changed(gscl)                               // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                       // if i-rate variable change trigger is '1'...
  reinit START                                            // begin a reinitialisation pass from label 'start'
  endif
START:
  lowL:a, highL:a, bandL:a svfilter sigL, kcf, gkq, i(gscl) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  lowR:a, highR:a, bandR:a svfilter sigR, kcf, gkq, i(gscl) // FILTER EACH CHANNEL SEPARATELY USING svfilter
  rireturn                                                // return from reinitialisation pass to performance time passes
  OutL:a = sum:a(lowL * gLowGain, highL * gHighGain, bandL * gBandGain) // create a mix for the left and right output signals
  OutR:a = sum:a(lowR * gLowGain, highR * gHighGain, bandR * gBandGain) // create a mix for the left and right output signals
  outs (OutL * gGlobalGain) * 2.7, (OutR * gGlobalGain) * 2.7 // SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gkGlobalGain
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
