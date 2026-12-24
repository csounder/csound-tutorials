<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-duck401-modern.csd: Ducking
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0
gad1@global:a init 0
ga2@global:a init 0
gad2@global:a init 0

instr 1

  amp:i = table:i(8, 64)
  del:i = table:i(9, 64)
  del1:i = table:i(4, 64)
  ad1:a = diskin:a("hamlet.aif", 1, del)
  a1:a = diskin:a("hamlet.aif", 1, del + del1)
  gad1 = gad1 + ad1 * amp
  ga1 = ga1 + a1 * amp

endin

instr 2

  amp:i = table:i(10, 64)
  del:i = table:i(11, 64)
  del1:i = table:i(4, 64)
  ad2:a = diskin:a("brahms.aif", 1, del)
  a2:a = diskin:a("brahms.aif", 1, del + del1)
  gad2 = gad2 + ad2 * amp
  ga2 = ga2 + a2 * amp

endin

instr 90

  amp:i = table:i(0, 64)    // output gain
  imax1:i = table:i(1, 64)  // threshold level (RMS)
  comp1:i = table:i(2, 64)  // compression ratio below thr. level
  comp2:i = table:i(3, 64)  // compression ratio above thr. level
  att:i = table:i(5, 64)    // RMS envelope attack speed
  dec:i = table:i(6, 64)    // RMS envelope decay speed
  frq1:i = table:i(7, 64)   // lowpass filter freq.
  duck1:i = table:i(12, 64) // duck level
  min1:i = table:i(13, 64)  // min. thr. level
  min1 = min1 * 32768
  imax1 = imax1 * 32768
  comp1 = comp1 - 1
  comp2 = comp2 - 1
  lvl:k init 0
  lvlx:k init 0

  ad1:a = gad2
  a1:a = ga2
  ad2:a = gad1
  a2:a = ga1
  gad1 = 0
  ga1 = 0
  gad2 = 0
  ga2 = 0

  atmp:a = a2 * a2 * duck1 * duck1
  ktmp:k = downsamp(atmp)
  atmp = tone(atmp, (ktmp > lvlx ? att : dec))
  atmp = butterlp(atmp, frq1)
  lvlx = downsamp(atmp)
  kmax1:k = imax1 - sqrt(lvlx < 0.25 ? 0.25 : lvlx)
  kmax1 = (kmax1 < min1 ? min1 : kmax1)

  atmp = a1 * a1
  ktmp = downsamp(atmp)
  atmp = tone(atmp, (ktmp > lvl ? att : dec))
  atmp = butterlp(atmp, frq1)
  lvl = downsamp(atmp)
  ktmp = sqrt(lvl < 0.25 ? 0.25 : lvl) / kmax1
  ktmp = (ktmp < 1 ? exp(log(ktmp) * comp1) : exp(log(ktmp) * comp2))

  outall (ad1 * ktmp + ad2) * amp

endin
</CsInstruments>
<CsScore>
t 0.00 120.000  // tempo

i 1 0.0000 10.000  // 1. input file
i 2 0.0000 10.000  // 2. input file (compressed)

i 90 0.0000 10.000  // total length in beats

f 64 0 16 -2
    1.0      // output gain COMPRESSOR PARAMETERS
    0.5      // threshold level (RMS)
    1.0      // compression ratio below thr. level
    1.0      // compression ratio above thr. level
    0.02     // time diff. between envelope and audio signal (sec.)
    100      // RMS envelope attack speed
    100      // RMS envelope decay speed
    25       // envelope lowpass filter frequency (Hz)
    1.0      // 1. input file gain INPUT FILE PARAMETERS
    0.000    // 1. input file start position (sec.)
    1.0      // 2. input file gain
    0.000    // 2. input file start position (sec.)
    1.0      // 1. file RMS level to 2. file threshold
    0.25     // min. thr. level of compressor of 2nd input file

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
