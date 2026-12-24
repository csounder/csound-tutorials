<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ppl-own-fft.csd: An Opcode of Your Own for the FFT
; Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; this user defined opcode (UDO) sets some default parameters
          opcode    my_pvsanal, f, a
aInput    xin
fOutput   pvsanal   aInput, 1024, 256, 1024, 1
          xout      fOutput
          endop

          instr     FFT_live

; play back a soundfile
aSound    diskin    "Viola.aiff", 1, 0, 1
; or use the live input
; aSound inch 1

; i analyse the audio signal by FFT with our own UDO
fSound    my_pvsanal aSound

; now we transpose the sound in the frequency domain
kTranspose init      500  ; transposition, -1e+12 to 1e+12
fTranspose pvscale   fSound, cent(kTranspose)

; i go back to time domain
aOutput   pvsynth   fTranspose

; output to hear the sound
          outs      aOutput, aOutput

          endin
</CsInstruments>
<CsScore>
i "FFT_live" 0 36
</CsScore>
</CsoundSynthesizer>
