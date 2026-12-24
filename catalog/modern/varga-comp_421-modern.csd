<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-comp_421-modern.csd: Compressor for One Band
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = table:i(0, 64)    // output gain
  HPf:i = table:i(1, 64)    // min. frequency
  LPf:i = table:i(2, 64)    // max. frequency
  max1:i = table:i(3, 64)   // threshold level (RMS)
  ampx:i = table:i(4, 64)   // compressed band gain
  comp1:i = table:i(5, 64)  // compression ratio below thr. level
  comp2:i = table:i(6, 64)  // compression ratio above thr. level
  del1:i = table:i(7, 64)   // time diff. between envelope and audio signal (sec.)
  att:i = table:i(8, 64)    // RMS envelope attack speed
  dec:i = table:i(9, 64)    // RMS envelope decay speed
  frq1:i = table:i(10, 64)  // envelope lowpass filter frequency (Hz)
  max1 = max1 * 32768
  comp1 = comp1 - 1
  comp2 = comp2 - 1
  lvl:k init 0

  d1x:a = soundin("dl_break1.aif") // sound input
  ad1:a = butterhp(d1x, HPf)
  ad1 = butterlp(ad1, LPf)
  d1x = d1x - ad1
  a1x:a = soundin("dl_break1.aif", del1)
  a1:a = butterhp(a1x, HPf)
  a1 = butterlp(a1, LPf)

  atmp:a = a1 * a1
  ktmp:k = downsamp(atmp)
  atmp = tone(atmp, (ktmp > lvl ? att : dec))
  atmp = butterlp(atmp, frq1)
  lvl = downsamp(atmp)
  ktmp = sqrt(lvl < 0.25 ? 0.25 : lvl) / max1
  ktmp = (ktmp < 1 ? exp(log(ktmp) * comp1) : exp(log(ktmp) * comp2))

  outall ((ktmp * ampx * ad1 + d1x) * amp) * 0.6

endin
</CsInstruments>
<CsScore>
t 0.00 60.000

i 1 0.0000 1.5  // length in seconds

f 64 0 16 -2
    1.4      // output gain
    10       // min. frequency
    21000    // max. frequency
    0.5      // threshold level (RMS)
    1.0      // compressed band gain
    1.0      // compression ratio below thr. level
    1.0      // compression ratio above thr. level
    0.02     // time diff. between envelope and audio signal (sec.)
    100      // RMS envelope attack speed
    100      // RMS envelope decay speed
    25       // envelope lowpass filter frequency (Hz)

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
