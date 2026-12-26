<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-pitch-and-shift-modern.csd: Shift or Scale
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 2048, 128, 2048, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 4096, 128, 4096, 1)

// table for exp slider
gExp8@global:i = ftgen(0, 0, 129, -25, 0, 0.125, 128, 8.0)
gExp20000@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 20000)

opcode FilePlay2, aa, Skoo                               // Credit to Joachim Heintz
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

instr 10                                                 // gui
  trig:k = metro(10)
  if (trig == 1) then
  gshift@global:k init 300                               // Frequency_Shift, -5000 to 5000
  ggain@global:k init 2.088                              // Gain_Rescale, 0 to 4
  lowest:k init 0.406                                    // Lowest_Frequency, 0 to 1
  glowest@global:k = tablei:k(lowest, gExp20000, 1)

  scal:k init 0.538                                      // Frequency_Rescale, 0 to 1
  gscal@global:k = tablei:k(scal, gExp8, 1)

  gOutGain@global:k init 0.452                           // Output_Gain, 0 to 1
  gkeepform@global:k init 0                              // Keepform, 0 to 2: Do not preserve formants | Impose original amplitudes | Keep original spectral envelope
  ginput@global:k init 2                                 // Input, 0 to 2: Live Input | Voice | Drum Loop
  gFFTattributes@global:k init 0                         // FFTattributes, 0 to 3: 512 256 1024 1 | 1024 256 1024 1 | 2048 128 2048 1 | 4096 128 4096 1
  endif
endin

instr 1
  if ginput=0 then                                       // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  sig:a = diskin2:a("fox.wav", 1, 0, 1)                  // the live input
  elseif ginput=1 then                                   // IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
  Sfile1:S = "AndItsAll.wav"                             // _Browse1
  // output  opcode file_path| speed | inskip | wraparound (1=on)
  sig, sigR:a FilePlay2 Sfile1, 1, 0, 1                  // read a stored audio file from the hard drive
  else                                                   // if 'input' switch is not set to 'stored file' then implement the next line of code
  Sfile2:S = "loop.wav"                                  // _Browse2
  // output  opcode file_path| speed | inskip | wraparound (1=on)
  sig, sigR FilePlay2 Sfile2, 1, 0, 1                    // read a stored audio file from the hard drive
  endif                                                  // end of 'if'...'then' branching
  kSwitch:k = changed(ggain, gkeepform, gFFTattributes)  // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                                      // if i-rate variable change trigger is '1'...
  reinit START                                           // begin a reinitialisation pass from label 'start'
  endif
START:
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)
  overlap:i = table:i(1, i(gFFTattributes) + 1)
  winsize:i = table:i(2, i(gFFTattributes) + 1)
  wintype:i = table:i(3, i(gFFTattributes) + 1)

  fsig1:f = pvsanal(sig, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  // output  opcode input | shift_amount | lowest_expected_frequency | formant_mode  |   gain
  fsig2:f = pvshift(fsig1, gshift, glowest, i(gkeepform), i(ggain)) // shift frequencies of the input f-signal
  // output  opcode input | rescale_value | formant_mode |   gain
  fsig3:f = pvscale(fsig2, gscal, i(gkeepform), i(ggain)) // RESCALE THE FREQUENCY VALUES ACCORDING TO THE INPUT ARGUMENT gkscal.
  // output  opcode input
  aresyn:a = pvsynth(fsig3)                              // resynthesize the f-signal as an audio signal
  rireturn                                               // return from reinitialisation pass to performance time passes
  outs (aresyn * gOutGain) * 0.45, (aresyn * gOutGain) * 0.45 // send the rescaled, resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 30  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
