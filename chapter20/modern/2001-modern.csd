<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2001-modern.csd: A Sine Wave from Its Formula
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2001                                   // 440 Hz sine wave at full amplitude
  time:a = phasor(440)                       // from 0 to 1, 440 times a second
  outall(0.98 * sin(2 * $M_PI * time))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2001  0     5
</CsScore>
</CsoundSynthesizer>
