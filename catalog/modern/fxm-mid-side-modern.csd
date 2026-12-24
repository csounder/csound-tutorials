<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-mid-side-modern.csd: Middle and Side
// Stefano Cucchi. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// By Stefano Cucchi 2021

instr 2                                    // MID_SIDE encoding from a STEREO file
  LEFT:a = diskin2:a("fox.wav", 1, 0, 1)   // the live input
  RIGHT:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  MID:a = LEFT + RIGHT                     // The MID is the MONO part of the signal
  SIDE:a = LEFT - RIGHT                    // The SIDE is the difference between LEFT and RIGHT
  outs MID * 0.18, SIDE * 0.18
endin
</CsInstruments>
<CsScore>
i 2 0 7
</CsScore>
</CsoundSynthesizer>
