<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-string-resonator-modern.csd: A String That Listens
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gExp1@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 10000.0) // table for exp slider

opcode FilePlay2, aa, Skoo       // Credit to Joachim Heintz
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

instr 1                          // gui & input
  // gui
  trig:k = metro(10)
  if (trig == 1) then
  ingain:k init 0.37             // InputGain
  kfr:k init 0.172               // Frequency, 0 to 1
  gkfr@global:k = tablei:k(kfr, gExp1, 1)

  gfdbgain@global:k init 0.732   // Feedback
  gamp@global:k init 0.332       // Amplitude
  input:k init 0                 // Input

  Sfile_new:S = strcpy("")       // init to empty string
  Sfile:S = "Seashore.wav"       // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)
  endif
  // input
  if input == 0 then             // IF INPUT 'Audio File' IS SELECTED...
  New_file:k = changed(file)     // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then             // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                // begin a reinitialisation pass from label 'new_file'
  endif
NEW_FILE:
  gsigL@global:a, gsigR@global:a FilePlay2 Sfile, 1, 0, 1 // generate 2 audio signals from a sound file
  rireturn
  elseif input == 1 then         // IF INPUT 'Live' IS SELECTED...
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * ingain          // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * ingain          // SCALE USING 'Input Gain' SLIDER
  else                           // otherwise...
  kint:k = random:k(0.1, 0.4)    // interval between impulses is randomised slightly
  a1:a = mpulse(4, kint)         // generate impulses
  cfoct:k = randomi:k(6, 12, 2)  // generate random values for filter cutoff frequency (oct format)
  gsigL = butlp(a1, cpsoct(cfoct)) // lowpass filter stream of clicks
  gsigR = gsigL                  // set right channel signal to the same as the left channel signal
  endif
endin

instr 2
  kSwitch:k = changed(gfdbgain)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then              // if i-rate variable change trigger is '1'...
  reinit UPDATE                  // begin a reinitialisation pass from label 'update'
  endif
UPDATE:
  resL:a = streson(gsigL, gkfr, i(gfdbgain))
  resR:a = streson(gsigR, gkfr, i(gfdbgain))
  rireturn                       // return from reinitialisation pass to performance time passes
  outs resL * gamp, resR * gamp  // SEND streson OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
  clear gsigL, gsigR             // clear global audio variables
endin
</CsInstruments>
<CsScore>
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
