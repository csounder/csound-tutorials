<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-hilbert-shift-modern.csd: Frequency Shift Up and Down
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(1, 0, 131072, 10, 1)
gExp10000@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 10000.0) // table for exp slider

opcode FilePlay2, aa, Skoo             // Credit to Joachim Heintz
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

instr 1                                // gui
  setksmps 1

  Sfile_new:S = strcpy("")             // init to empty string

  trig:k = metro(10)
  if (trig == 1) then
  gfshift@global:k init 400            // Frequency shift, -2000 to 2000
  gfshiftmlt@global:k init 0.368       // Frequency shift multiplier, -1 to 1
  gingain@global:k init 0              // Source: Input gain, 0 to 1
  VCOfrq:k init 0.604                  // Source: Saw frequency, 0 to 1
  gVCOfrq@global:k = tablei:k(VCOfrq, gExp10000, 1)

  gUpShiftGain@global:k init 0.664     // Up shift gain, 0 to 1
  gDownShiftGain@global:k init 0.586   // Down Shift_Gain
  gFB_Gain@global:k init 0.63          // Mixer: Feedback gain, 0 to 1
  gdwmix@global:k init 1               // Mixer: Dry wet mix, 0 to 1
  goutgain@global:k init 0.582         // Mixer: Output gain, 0 to 1

  fshift:k = gfshift * gfshiftmlt      // FREQUENCY VALUE IS DERIVED FROM PRODUCT OF 'Frequency Shift' AND 'Frequency Shift Multiplier' SLIDER
  trig1:k = changed(fshift)
  if trig1 == 1 then

  endif

  gsoundfile@global:k init 1           // Source: Input, 0 to 2: Live Input | File Input | Saw Gen

  gSfile@global:S = "808loopMono.wav"  // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  gfile@global:k = strcmpk(Sfile_new, Sfile_old)
  endif
endin

instr 2                                // hilbert filtering instrument
  setksmps 1
  mix:a init 0                         // INITIALISE amix SIGNAL (NEEDED FOR FEEDBACK SIGNAL ON INITIAL PASS)

  fshift:k = gfshift * gfshiftmlt      // FREQUENCY VALUE IS DERIVED FROM PRODUCT OF 'Frequency Shift' AND 'Frequency Shift Multiplier' SLIDER

  porttime:k = linseg:k(0, 0.001, 0.05, 1, 0.05) // portamento function rises from zero
  VCOfrq:k = portk(gVCOfrq, porttime)  // portamento applied to variable
  fshift = portk(fshift, porttime)     // portamento applied to variable

  // source sound is selected
  if gsoundfile == 0 then              // if button-bank value is 0...
  ain:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  ain = ain * gingain                  // live input multiplied by input gain slider value
  elseif gsoundfile == 1 then          // if button-bank value is 1...
  New_file:k = changed(gfile)          // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if New_file == 1 then                // if i-rate variable change trigger is '1'...
  reinit NEW_FILE                      // begin a reinitialisation pass from label 'start'
  endif
NEW_FILE:
  // outputs   opcode file  | speed | inskip | looping (0=off 1=on)
  ain, sigR:a FilePlay2 gSfile, 1, 0, 1 // ain IS SAMPLE FILE
  rireturn                             // return from reinitialisation pass to performance time passes
  else
  ain = vco(0.061, VCOfrq, 1, 0.5, gsine) // ain IS SAW WAVEFORM SAMPLE
  endif                                // end of conditional branching

  ain = ain + (mix * gFB_Gain)         // ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
  areal:a, aimag:a hilbert ain         // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other

  // quadrature oscillators. i.e. 90 out of phase with respect to each other
  // oututs opcode amplitude | freq. | function_table | initial_phase (optional;defaults to zero)
  asin:a = oscili:a(1, fshift, gsine, 0)
  acos:a = oscili:a(1, fshift, gsine, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  upshift:a = (mod1 - mod2)
  // downshifting output
  downshift:a = (mod1 + mod2)
  // CREATE A MIX OF THE UPSHIFTING OUTPUT SIGNAL AND THE DOWNSHIFTING OUTPUT SIGNAL. MIX IS CONTROLLED BY FLTK SLIDERS 'Up-Shift Gain' AND 'Down-Shift Gain'
  mix = sum:a(upshift * gUpShiftGain, downshift * gDownShiftGain)
  // create a dry/wet mix
  mix = ntrpol:a(ain, mix, gdwmix)     // dry/wet mix is created
  outs (mix * goutgain)*0.513, (mix * goutgain)*0.513  // SEND AUDIO TO OUTPUT AND SCALE USING THE FLTK SLIDER DERIVED VARIABLE gKoutgain
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 1 0 36  // GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
