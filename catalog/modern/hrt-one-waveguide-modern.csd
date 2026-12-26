<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-one-waveguide-modern.csd: One Waveguide
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// tables for exp slider
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 10000.0)
gExp2@global:i = ftgen(0, 0, 129, -25, 0, 20.0, 128, 20000.0)

opcode FilePlay2, aa, Skoo          // Credit to Joachim Heintz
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

instr 1                             // gui & input
  // gui
  trig:k = metro(10)
  if (trig == 1) then
  ingain:k init 0.504               // InputGain, 0 to 1
  freq:k init 0.482                 // Frequency, 0 to 1
  gfreq@global:k = tablei:k(freq, gExp1, 1)

  cutoff:k init 0.62                // Lowpass cutoff frequency, 0 to 1
  gcutoff@global:k = tablei:k(cutoff, gExp2, 1)

  gfeedback@global:k init 0.691     // Feedback, 0 to 0.999
  gamp@global:k init 0.636          // Output amplitude scaling, 0 to 1
  input:k init 0                    // Input, 0 to 2: Audio File | Live Input | Impulses

  Sfile_new:S = strcpy("")          // init to empty string
  Sfile:S = "Seashore.wav"          // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(Sfile)
  file:k = strcmpk(Sfile_new, Sfile_old)
  endif
  // input
  if input == 0 then                // IF INPUT 'Audio File' IS SELECTED...
  New_file:k = changed(file)        // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file=1 then                // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                   // begin a reinitialisation pass from label 'new_file'
  endif
NEW_FILE:
  gsigL@global:a, gsigR@global:a FilePlay2 Sfile, 1, 0, 1 // generate 2 audio signals from a sound file
  rireturn
  elseif input == 1 then            // IF INPUT 'Live' IS SELECTED...
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL
  gsigL = sigL * ingain             // SCALE USING 'Input Gain' SLIDER
  gsigR = sigR * ingain             // SCALE USING 'Input Gain' SLIDER
  else                              // otherwise...
  kint:k = random:k(0.1, 0.4)       // interval between impulses is randomised slightly
  a1:a = mpulse(4, kint)            // generate impulses
  cfoct:k = randomi:k(6, 12, 2)     // generate random values for filter cutoff frequency (oct format)
  gsigL = butlp(a1, cpsoct(cfoct))  // lowpass filter stream of clicks
  gsigR = gsigL                     // set right channel signal to the same as the left channel signal
  endif
endin

instr 2
  iporttime:i = 0.01                // i-rate variable definition of portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // ramping up from zero version of portamento time variable
  kfreq:k = portk(gfreq, kporttime) // smooth variable changes with portk
  afreq:a = interp(kfreq)           // interpolate to create a-rate version of k-rate variable

  // output opcode |  input | delay/comb_freq | lpf_cutoff_freq | feedback_ratio
  resL:a = wguide1(gsigL, afreq, gcutoff, gfeedback)
  resR:a = wguide1(gsigR, afreq, gcutoff, gfeedback)

  outs resL * gamp, resR * gamp     // SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
  clear gsigL, gsigR                // clear global audio variables
endin
</CsInstruments>
<CsScore>
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
