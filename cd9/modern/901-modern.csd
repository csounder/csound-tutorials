<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 901-modern.csd: Tutorials 1 and 2: One Pluck
// Matt Ingalls. From The Csound Book, CD-ROM chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 901                             // begins the instrument definition
  sig:a = pluck(0.5, 440, 440, 0, 1)  // CALLS THE pluck OPCODE AND RETURNS AN AUDIO SIGNAL
  outall sig                          // sends the signal to the output
endin                                 // ends the instrument definition
</CsInstruments>
<CsScore>
//ins  strt  dur
i 901  0     5
</CsScore>
</CsoundSynthesizer>
