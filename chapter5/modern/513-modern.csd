<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 513-modern.csd: The Same Macro with an Argument
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 4096, 10, 1)  // sine
Hollow@global:i = ftgen(2, 0, 4096, 10, 10, 0, 5, 0, 2, 0, 1)  // odd harmonics
Saw@global:i    = ftgen(3, 0, 4096, 10, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1)  // 16 falling harmonics
Buzzy@global:i  = ftgen(4, 0, 4096, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // 16 equal harmonics

Reverb@global:a = init(0)

#define REVERB(A) #Reverb += $A.
  outall($A.)#

instr 515
  sig:a = oscil(p4, p5, p6)
  $REVERB(sig)
endin

instr 516
  string:a = wgpluck2(p8, p4, p5, p6, p7)
  $REVERB(string)
endin

instr 599                                    // the reverb
  outall(nreverb(Reverb * 0.1, 12.6, 0.1))
  clear(Reverb)
endin
</CsInstruments>
<CsScore>
// ins  strt  dur  amp   frq  fun
i 515  0     2    0.3   220  1
i 515  4     2    0.3   220  2
i 515  8     2    0.3   220  3
i 515  12    2    0.3   220  4
b 20
// ins  strt  dur  amp   pch  pluk  pick  refl
i 516  0     4    0.3   52   0.01  0.2   0.99
i 516  0     4    0.3   50   0.02  0.5   0.79
i 516  0     4    0.3   49   0.1   0.3   0.39
i 516  6     4    0.3   42   0.01  0.2   0.99
i 516  6     4    0.3   40   0.02  0.5   0.79
i 516  6     4    0.3   39   0.1   0.3   0.39
b 32
i 516  0     0.1  0.15  100  0.01  0.01  0.01
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    >     >    >     >     >
i 516  +     .    0.6   1000 0.9   0.9   0.9
b 37
i 516  0     10   0.3   32   0.01  0.2   0.99
i 516  0.1   .    .     31   0.02  0.5   0.79
i 516  0.2   .    .     30   0.03  0.3   0.39
i 516  0.3   .    .     39   0.04  0.1   0.29
i 516  0.4   .    .     38   0.05  0.5   0.19
i 516  0.5   .    .     37   0.06  0.6   0.09
i 516  0.6   .    .     36   0.07  0.7   0.49
i 516  0.7   .    .     35   0.08  0.8   0.59
i 516  0.8   .    .     34   0.09  0.8   0.89
b 0
i 599  0     60                              // the reverb lasts through it all
</CsScore>
</CsoundSynthesizer>
