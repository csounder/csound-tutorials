<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-panster-modern.csd: Buzz with Everything on Tables
// Jean-Michel Darremont. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab4@global:i = ftgen(4, 0, 1024, 7, 10000, 1024, 10000)
Tab9@global:i = ftgen(9, 0, 16385, 11, 1, 1)

// jean-michel darremont
// gbuzzst.orc

// p4 = amp tab
// p5 = freq tab
// p6 = nb harmonics
// p7 = lowest harmonic
// p8 = harmonics amp rate factor tab (1 => equal rate for all harmonics)
// f9 = cosine tab
// f3 = pan tab
// f10= rev tab

instr 1

  tabamp:i = 4
  tabfreq:i = 5
  tabharmamprate:i = 8

  amp:k = oscil1i(0, p4, p3, tabamp)
  freq:k = oscil1i(0, p5, p3, tabfreq)
  nbharm:k = p6
  lowharm:k = p7

  harmamprate:k = oscil1i(0, p8, p3, tabharmamprate)
  kpan:k = oscil1i(0, 1, p3, 3)  // p3=dur, pantab=3

  del:i = 0.005
  dclic:k = linseg:k(0, del, 1, p3 - (100 * del), 1, del, 0)

  sig:a = gbuzz(amp, freq, nbharm, lowharm, harmamprate, 9)
  outs (sig * dclic * kpan) / 32768, (sig * dclic * (1 - kpan)) / 32768
endin
</CsInstruments>
<CsScore>
// JEAN-MICHEL DARREMONT
// SCORE
// AMP

// FREQ
f 5 0 1024 7 115.0 51 105.5941 51 105.0 52 105.495 51 106.3861 51 107.4752 51 108.0693 51 109.1584
    52 111.7327 51 113.2178 51 113.7129 51 113.8119 51 113.7129 52 109.8515 51 109.4554 51 109.4554
    51 110.0495 51 112.3267 52 113.6139 51 114.604 51 115.0

// HARMONICS DECREASE RATE
f 8 0 1024 7 0 51 40 51 139 52 267 51 495 51 554 51 554 51 515 52 129 51 119 51 129 51 178 51 327 52
    584 51 693 51 752 51 861 51 950 52 1000 51 941 51 0

// COSINUS WAVE
// PAN TABLE
f 3 0 4096 7 1.0 205 0.9604 205 0.8614 204 0.7327 205 0.505 205 0.4455 205 0.4455 205 0.4851 204
    0.8713 205 0.8812 205 0.8713 205 0.8218 205 0.6733 204 0.4158 205 0.3069 205 0.2475 205 0.1386
    205 0.0495 204 0.0 205 0.0594 205 1.0

//p1 p2 p3 p4   p5     p6  p7 p8
i 1  0  10 3000 64     128 1  0.95
i 1  0  10 3000 64.032 128 1  0.95
i 1  0  10 3000 64.064 128 1  0.95
i 1  0  10 3000 64.096 128 1  0.95
i 1  0  10 3000 64.128 128 1  0.95
e
</CsScore>
</CsoundSynthesizer>
