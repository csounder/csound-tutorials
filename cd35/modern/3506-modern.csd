<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3506-modern.csd: Choose Your Bells
// Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 2048, 10, 1)  // SINE
Curve@global:i = ftgen(2, 0, 512, 8, 0, 256, .3, 256, 1, 256, 2)  // LOUDNESS CURVE

gfreq@global:i = 400
gcar1@global:i = 0.38  // 1.1 for a lot of modulation

instr 1
  amp:k = linen:k(1, 1, p3, 1)
  amp = table:k(amp * 511, 2)
  amp2:k = linseg:k(0, 1, 1, p3 - 2, 1, 1, 0.5)
  amp2 = table:k(amp2 * 511, 2)
  a1:a = foscil(0.45 * amp, gfreq, 1, p4, amp2 * gcar1, 1, -1)
  outall a1
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  ratio
i 1    0     3    .44
i 1    3     3    .43
i 1    6     3    .42
i 1    9     3    .41
i 1    12    3    .4
i 1    15    3    .39
i 1    18    3    .38
i 1    21    3    .37
i 1    24    3    .36
i 1    27    3    .35
i 1    30    3    .32
i 1    33    3    .31
i 1    36    3    .3
i 1    39    3    .29
i 1    42    3    .28
i 1    45    3    .27
i 1    48    3    .26
i 1    51    3    .24
i 1    54    3    .23
i 1    57    3    .22
i 1    60    3    .21
i 1    63    3    .19
i 1    66    3    .18
i 1    69    3    .17
i 1    72    3    .16
</CsScore>
</CsoundSynthesizer>
