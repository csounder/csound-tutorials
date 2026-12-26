<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-two-waveguides-modern.csd: Two Waveguides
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
  ingain:k init 0.502               // InputGain, 0 to 1
  freq1:k init 0.18                 // Frequency 1, 0 to 1
  gfreq1@global:k = tablei:k(freq1, gExp1, 1)

  freq2:k init 0.216                // Frequency 2, 0 to 1
  gfreq2@global:k = tablei:k(freq2, gExp1, 1)

  cutoff1:k init 0.606              // Lowpass cutoff frequency 1, 0 to 1
  gcutoff1@global:k = tablei:k(cutoff1, gExp2, 1)

  cutoff2:k init 0.316              // Lowpass cutoff frequency 2, 0 to 1
  gcutoff2@global:k = tablei:k(cutoff2, gExp2, 1)

  gfeedback1@global:k init 0.176    // Feedback 1, 0 to 0.999
  gfeedback2@global:k init 0.292    // Feedback 2, 0 to 0.999
  gamp@global:k init 0.7            // Output amplitude scaling, 0 to 1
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

instr 2                             // WGUIDE2 instrument
  iporttime:i = 0.1                 // i-rate variable definition of portamento time
  kporttime:k = linseg:k(0, 0.01, iporttime, 1, iporttime) // ramping up from zero version of portamento time variable
  kfreq1:k = portk(gfreq1, kporttime) // smooth variable changes with portk
  afreq1:a = interp(kfreq1)         // interpolate to create a-rate version of k-rate variable
  kfreq2:k = portk(gfreq2, kporttime) // smooth variable changes with portk
  afreq2:a = interp(kfreq2)         // interpolate to create a-rate version of k-rate variable

  // output opcode | input  |    FREQ1&2    | lpf_cutoff_freq 1&2 | feedback_ratio 1&2
  resL:a = wguide2(gsigL, afreq1, afreq2, gcutoff1, gcutoff2, gfeedback1, gfeedback2)
  resR:a = wguide2(gsigR, afreq1, afreq2, gcutoff1, gcutoff2, gfeedback1, gfeedback2)
  resL = dcblock2(resL)             // block DC offset
  resR = dcblock2(resR)             // block DC offset
  outs resL * gamp, resR * gamp     // SEND wguide2 OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE GUI SLIDER VARIABLE gkamp
  clear gsigL, gsigR                // clear global audio variables
endin

instr 3                             // init

endin
</CsInstruments>
<CsScore>
i 1 0 36  // GUI
i 3 0 0.01  // INIT
i 2 0 12
</CsScore>
</CsoundSynthesizer>
