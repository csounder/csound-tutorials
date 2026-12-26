<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-freeze-modern.csd: Freeze the Spectrum
// Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 2048, 128, 2048, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 4096, 128, 4096, 1)

opcode FilePlay2, aa, Skoo                       // Credit to Joachim Heintz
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

instr 10                                         // gui
  trig:k = metro(10)
  if (trig == 1) then
  gOutGain@global:k init 0.344                   // Output_Gain, 0 to 1
  ginput@global:k init 2                         // Input, 0 to 2: Live Input | Voice | Drum Loop
  gFFTattributes@global:k init 2                 // FFTattributes, 0 to 3: 512 256 1024 1 | 1024 256 1024 1 | 2048 128 2048 1 | 4096 128 4096 1
  freeze:k init 0                                // Freeze, 0 to 3: No Freeze | Freeze Amplitudes | Freeze Frequencies | Freeze Amplitudes and Frequencies
  if (freeze == 0) then
  gfreeza@global:k = 0
  gfreezf@global:k = 0
  elseif (freeze == 1) then
  gfreeza = 1
  gfreezf = 0
  elseif (freeze == 2) then
  gfreeza = 0
  gfreezf = 1
  else
  gfreeza = 1
  gfreezf = 1
  endif
  endif
endin

instr 1
  if ginput=0 then                               // IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
  sig:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  elseif ginput=1 && (gfreeza + gfreezf) != 2 then // IF 'INPUT' SWITCH IS SET TO 'Voice' AND FREEZE ALL IS NOT ACTIVATED THEN IMPLEMENT THE NEXT LINE OF CODE
  Sfile1:S = "AndItsAll.wav"                     // _Browse1
  // output  opcode  file_path| speed | inskip | wraparound (1=on)
  sig, sigR:a FilePlay2 Sfile1, 1, 0, 1          // read a stored audio file from the hard drive
  elseif ginput=2 then                           // IF 'INPUT' SWITCH IS SET TO 'Drum Loop' THEN IMPLEMENT THE NEXT LINE OF CODE
  Sfile2:S = "loop.wav"                          // _Browse2
  // output  opcode  file_path| speed | inskip | wraparound (1=on)
  sig, sigR FilePlay2 Sfile2, 1, 0, 1            // read a stored audio file from the hard drive
  endif                                          // end of 'if'...'then' branching
  kSwitch:k = changed(gFFTattributes)            // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                              // if i-rate variable change trigger is '1'...
  reinit START                                   // begin a reinitialisation pass from label 'start'
  endif                                          // end of conditional branching
START:                                           // label
  FFTsize:i = table:i(0, i(gFFTattributes) + 1)  // read FFT attribut from table
  overlap:i = table:i(1, i(gFFTattributes) + 1)  // read FFT attribut from table
  winsize:i = table:i(2, i(gFFTattributes) + 1)  // read FFT attribut from table
  wintype:i = table:i(3, i(gFFTattributes) + 1)  // read FFT attribut from table

  fsig1:f = pvsanal(sig, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  // output opcode  input | freeze_amplitudes | freeze_frequecies
  fsig2:f = pvsfreeze(fsig1, gfreeza, gfreezf)   // FREEZE AMPLITUDES OR FREQUENCIES (OR NEITHER) ACCORDING TO THE SWITCHES gkfreeza AND gkfreezf
  // output opcode  input
  aresyn:a = pvsynth(fsig2)                      // resynthesize the f-signal as an audio signal
  rireturn                                       // return from reinitialisation pass to performance time passes
  outs (aresyn * gOutGain) * 2.6, (aresyn * gOutGain) * 2.6 // send the rescaled, resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 30  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
