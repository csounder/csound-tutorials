<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-own-fft-modern.csd: An Opcode of Your Own for the FFT
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// this user defined opcode (UDO) sets some default parameters
opcode my_pvsanal, f, a
  Input:a xin
  fOutput:f = pvsanal(Input, 1024, 256, 1024, 1)
  xout fOutput
endop

instr FFT_live

  // play back a soundfile
  Sound:a = diskin:a("Viola.aiff", 1, 0, 1)
  // or use the live input
  // aSound inch 1

  // i analyse the audio signal by FFT with our own UDO
  fSound:f = my_pvsanal(Sound)

  // now we transpose the sound in the frequency domain
  Transpose:k init 500  // transposition, -1e+12 to 1e+12
  fTranspose:f = pvscale(fSound, cent(Transpose))

  // i go back to time domain
  Output:a = pvsynth(fTranspose)

  // output to hear the sound
  outs Output, Output

endin
</CsInstruments>
<CsScore>
i "FFT_live" 0 36
</CsScore>
</CsoundSynthesizer>
