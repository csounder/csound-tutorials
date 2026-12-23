<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2602-modern.csd: FFT Convolution
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
EightPoint@global:i = ftgen(1, 0, 0, -1, "eightPoint.aif", 0, 0, 0)  // signal b, eight samples long

instr 2602                                   // FFT convolution
  outall(ftconv:a(soundin:a("fox.aif"), EightPoint, 1024) * p4)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  scale
i 2602  0     2.9  .304
</CsScore>
</CsoundSynthesizer>
