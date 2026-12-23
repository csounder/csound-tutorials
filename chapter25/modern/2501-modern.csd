<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2501-modern.csd: A Voice That Circles Your Head
// Elijah Breder and David McIntyre. From The Csound Book, chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2501                                   // hrtfer example
  azimuth:k = line(p4, p3, p5)               // moves around the head
  elevation:k = line(p6, p3, p7)             // moves up
  voice:a = soundin("speech1.aiff")
  left:a, right:a hrtfer voice, azimuth, elevation, "HRTFcompact"
  outch(1, left * 300, 2, right * 300)       // hrtfer is very quiet, so scale it up
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  az1  az2  el1  el2
i 2501  0     5    0    360  -45  45
</CsScore>
</CsoundSynthesizer>
