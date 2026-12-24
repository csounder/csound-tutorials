<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-waveset-scale-modern.csd: Waveset Time Stretch
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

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

instr 1                                 // waveset
  trig:k = metro(10)
  if (trig == 1) then
  reset:k init 0                        // Reset
  rep:k init 1                          // Repeats, 1 to 1000
  kgain:k init 0.556                    // Gain, 0 to 2
  input:k init 0                        // Input

  Sfile_new:S = strcpy("")              // init to empty string
  Sfile:S = "808loopMono.wav"           // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)
  endif

  kSwitch:k = changed(file, input, reset) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)

  if kSwitch == 1 then                  // if i-rate variable change trigger is '1'...
  reinit REINIT                         // begin a reinitialisation pass from label 'start'
  endif

REINIT:
  if input=0 then                       // CHECK STATUS OF kinput (GUI BUTTON)
  sig:a, aR:a FilePlay2 Sfile, 1, 0, 1  // read in sound file from disk
  else
  sig = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  aR = sig
  endif                                 // END OF if... BRANCHING

  // output opcode input | repeats | input_duration (optional)
  res:a = waveset(sig, rep, 5 * 60 * sr) // PASS THE AUDIO SIGNAL THROUGH waveset OPCODE. Input duration is defined in samples.
  // in this example the expression given equats to a 5 minute buffer
  outs res * kgain, res * kgain         // SEND waveset OUTPUT TO THE SPEAKERS
endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
