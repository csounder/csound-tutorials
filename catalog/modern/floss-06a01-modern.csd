<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-06a01-modern.csd: Play a File
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example written by Iain McCurdy

instr 1             // play audio from disk using diskin2 opcode
  Speed:k init 1    // playback speed
  Skip:i = 0        // inskip into file (in seconds)
  Loop:i = 0        // looping switch (0=off 1=on)
  // read audio from disk
  a1:a = diskin2:a("loop.wav", Speed, Skip, Loop)
  outall a1 * 0.89  // send audio to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 6
e
</CsScore>
</CsoundSynthesizer>
