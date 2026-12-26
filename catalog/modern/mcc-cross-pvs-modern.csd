<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-cross-pvs-modern.csd: One Sound Speaks Through Another
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode FilePlay2, aa, Skoo                          // Credit to Joachim Heintz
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

instr 10                                            // gui
  trig:k = metro(10)
  if (trig == 1) then
  gamp1@global:k init 0.256                         // Source amplitude, 0 to 1
  gamp2@global:k init 0.25                          // Destination amplitude, 0 to 1

  goct@global:k init 0                              // Source transpose: Octaves, -2 to 2
  gsemi@global:k init 0                             // Source transpose: Semitones, -12 to 12
  ginput@global:k init 1                            // Destination input, 0 to 1: Live Input | Drum Loop
  endif
endin

instr 1
  mlt:k = cpsoct(8 + goct + (gsemi / 12)) / cpsoct(8) // derive a playback speed ratio from transpose setting

  Sfile1:S = "SynthPad.wav"                         // _Browse1
  srcL:a, srcR:a FilePlay2 Sfile1, mlt, 0, 1        // read a stored audio file from the hard drive

  if ginput=0 then                                  // IF 'INPUT' SELECTOR IS ON 'Live Input'
  dest:a = diskin2:a("fox.wav", 1, 0, 1)            // the live input
  elseif ginput=1 then                              // IF 'INPUT' SELECTOR IS ON 'Drum Loop'
  Sfile2:S = "loop.wav"                             // _Browse2
  dest, sigR:a FilePlay2 Sfile2, 1, 0, 1            // read a stored audio file from the hard drive
  endif                                             // end of conditional branching

  FFTsize:i = 1024                                  // set FFT size to be used in analysis
  overlap:i = 256                                   // set overlap size to be used in analysis
  winsize:i = 1024                                  // set window size to be used in analysis
  wintype:i = 1                                     // set window type to be used in analysis
  fsrcL:f = pvsanal(srcL, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.
  fsrcR:f = pvsanal(srcR, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.
  fdest:f = pvsanal(dest, FFTsize, overlap, winsize, wintype) // analyse the audio signal. output an f-signal.

  fcrossL:f = pvscross(fsrcL, fdest, gamp1, gamp2)  // IMPLEMENT fsig CROSS SYNTHESIS
  fcrossR:f = pvscross(fsrcR, fdest, gamp1, gamp2)  // IMPLEMENT fsig CROSS SYNTHESIS

  // output opcode input
  resynL:a = pvsynth(fcrossL)                       // resynthesize the f-signal as an audio signal (left channel)
  resynR:a = pvsynth(fcrossR)                       // resynthesize the f-signal as an audio signal (right channel)
  outs resynL * 2.9, resynR * 2.9                   // send the resynthesized signal to the audio outputs
endin
</CsInstruments>
<CsScore>
// INSTR | START | DURATION
i 10 0 36  // GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
