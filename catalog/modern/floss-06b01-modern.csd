<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-06b01-modern.csd: A Loop from Memory
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example written by Iain McCurdy

// store audio in ram using GEN01 function table
gSoundFile@global:i = ftgen(0, 0, 1048576, 1, "loop.wav", 0, 0, 0)

instr 1               // play audio from function table using flooper2 opcode
  Amp:k init 1        // amplitude parameter
  kPitch:k init 1     // pitch/speed parameter
  LoopStart:k init 0  // point where looping begins (in seconds) - in this case the very beginning of the file
  LoopEnd:k = nsamp(gSoundFile) / sr // point where looping ends (in seconds) - in this case the end of the file
  CrossFade:k = 0     // cross-fade time
  // READ AUDIO FROM FUNCTION TABLE USING flooper2 OPCODE
  Sig:a = flooper2(Amp, kPitch, LoopStart, LoopEnd, CrossFade, gSoundFile)
  outall Sig * 0.85   // send audio to output
endin
</CsInstruments>
<CsScore>
i 1 0 6
</CsScore>
</CsoundSynthesizer>
