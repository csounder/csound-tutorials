<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 3702-modern.csd: A Cluster of Gongs
// Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Gong81@global:i = ftgen(81, 0, 524288, 1, "v81.flac", 0, 0, 0)  // GONG
Gong82@global:i = ftgen(82, 0, 524288, 1, "v82.flac", 0, 0, 0)  // THE SAME GONG, REVERSED
Fn102@global:i  = ftgen(102, 0, 256, 7, 1, 256, 1)  // ALWAYS 1

ggain@global:i = 0.48  // level of the whole piece
grev@global:a init 0
gfiltr@global:a init 0

instr 2                // loscil
  nrf:i = p4           // p4: the sound file function number
  ampl:i = p5          // p5: constant amplitude (value between 0 and 1)
  ibal:i = p6          // p6: panorama (from left)
  amp:i = p7           // p7: max frequency in relation to value 200
  iff:i = p8           // p8: pitch change function
  rev:i = p9           // p9: add global reverb or not: 1 yes, 0 no
  filtr:i = p10        // p10: add global filter or not: 1 yes, 0 no
  freq:k = oscil:k(amp, 1 / p3, iff)
  if ibal <= 1 goto contin // localization of sound changing in time or not
  kbal:k = oscil:k(1, 1 / p3, ibal)
  goto contin2
contin:
  kbal = ibal
contin2:
  aout:a = loscil(ampl, freq, nrf, 200)
  if rev == 0 goto cont1
  grev = aout
cont1:
  if filtr == 0 goto cont2
  gfiltr = aout
  goto cont3
cont2:
  outch 1, ggain * (kbal * aout), 2, ggain * ((1 - kbal) * aout)
cont3:
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  sound  amp   pan  freq    ffn  rev  filt
i 2    9.95  10   82     0.75  0.9  200     102  0    0
i 2    16.5  10   81     0.75  0.1  200     102  0    0
i 2    7.92  10   82     0.75  0.8  156.25  102  0    0
i 2    16.4  10   81     0.75  0.2  156.25  102  0    0
i 2    5.8   15   82     0.75  0.7  125     102  0    0
i 2    16.3  15   81     0.75  0.3  125     102  0    0
i 2    3.12  15   82     0.75  0.6  100     102  0    0
i 2    16.2  15   81     0.75  0.4  100     102  0    0
i 2    0     20   82     0.75  0.5  80      102  0    0
i 2    16.1  20   81     0.75  0.5  80      102  0    0
</CsScore>
</CsoundSynthesizer>
