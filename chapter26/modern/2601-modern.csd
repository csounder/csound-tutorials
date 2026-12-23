<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2601-modern.csd: Direct Convolution
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

signal_b@global:i[] = fillarray(0.002177629, 0.032279228, 0.153256114, 0.304044017,
                                0.304044017, 0.153256114, 0.032279228, 0.002177629)

instr 2601                                   // direct convolution
  a1:a = soundin("fox.aif")                  // signal a
  a2:a = delay1(a1)                          // the same, later by one sample
  a3:a = delay1(a2)                          // by two
  a4:a = delay1(a3)
  a5:a = delay1(a4)
  a6:a = delay1(a5)
  a7:a = delay1(a6)
  a8:a = delay1(a7)
  // multiply and add
  first:a = signal_b[0] * a1 + signal_b[1] * a2 + signal_b[2] * a3 + signal_b[3] * a4
  second:a = signal_b[4] * a5 + signal_b[5] * a6 + signal_b[6] * a7 + signal_b[7] * a8
  outall(first + second)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2601  0     2.8
</CsScore>
</CsoundSynthesizer>
