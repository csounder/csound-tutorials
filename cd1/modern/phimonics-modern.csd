<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// phimonics-modern.csd: A Scale and a Timbre from the Golden Ratio
// Bill Alves. From The Csound Book, CD-ROM chapter 1. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Weights@global:i = ftgen(1, 0, 8, 20, 9)  // a Gaussian curve: how loud each partial is
Sine@global:i    = ftgen(2, 0, 8192, 10, 1)  // sine wave

instr 1
  maxamp:i = 0.3
  pchclass:i = 100 * frac(p5)
  phi:i = (1 + sqrt(5)) / 2
  fact:i = pow:i(phi, pchclass / 9)
  freq1:i = cpspch(6.00) * fact
  amp1:i = tablei:i(1 + pchclass / 9, 1)
  freq2:i = freq1 * phi
  amp2:i = tablei:i(2 + pchclass / 9, 1)
  fact = pow:i(phi, 2)
  freq3:i = freq1 * fact
  amp3:i = tablei:i(3 + pchclass / 9, 1)
  fact = pow:i(phi, 3)
  freq4:i = freq1 * fact
  amp4:i = tablei:i(4 + pchclass / 9, 1)
  fact = pow:i(phi, 4)
  freq5:i = freq1 * fact
  amp5:i = tablei:i(5 + pchclass / 9, 1)
  fact = pow:i(phi, 5)
  freq6:i = freq1 * fact
  amp6:i = tablei:i(6 + pchclass / 9, 1)
  fact = pow:i(phi, 6)
  freq7:i = freq1 * fact
  amp7:i = tablei:i(7 + pchclass / 9, 1)
  fact = pow:i(phi, 7)
  freq8:i = freq1 * fact
  amp8:i = tablei:i(8 + pchclass / 9, 1)
  env:k = linseg:k(0, 0.05, p4, p3 - 0.05, 0)  // p4 is max amp
  sig1:a = oscili:a(amp1, freq1, 2)            // fn table #2 is a sine wave
  sig2:a = oscili:a(amp2, freq2, 2)
  sig3:a = oscili:a(amp3, freq3, 2)
  sig4:a = oscili:a(amp4, freq4, 2)
  sig5:a = oscili:a(amp5, freq5, 2)
  sig6:a = oscili:a(amp6, freq6, 2)
  sig7:a = oscili:a(amp7, freq7, 2)
  sig8:a = oscili:a(amp8, freq8, 2)
  outall env * maxamp * (sig1 + sig2 + sig3 + sig4 + sig5 + sig6 + sig7 + sig8)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp  pch
i 1    0     1    1    8.00
i 1    +     .    1    8.01
i 1    +     .    1    8.02
i 1    +     .    1    8.03
i 1    +     .    1    8.04
i 1    +     .    1    8.05
i 1    +     .    1    8.06
i 1    +     .    1    8.07
i 1    +     .    1    8.08
i 1    +     .    1    9.00
i 1    +     .    1    9.01
i 1    +     .    1    9.02
i 1    +     .    1    9.03
i 1    +     .    1    9.04
i 1    +     .    1    9.05
i 1    +     .    1    9.06
i 1    +     .    1    9.07
i 1    +     .    1    9.08
i 1    +     .    1    10.00
i 1    +     .    1    10.01
i 1    +     .    1    10.02
i 1    +     .    1    10.03
i 1    +     .    1    10.04
i 1    +     .    1    10.05
i 1    +     .    1    10.06
i 1    +     .    1    10.07
i 1    +     .    1    10.08
i 1    +     .    1    11.00
</CsScore>
</CsoundSynthesizer>
