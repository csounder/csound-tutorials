<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-comp_402-modern.csd: Stereo Compressor
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = table:i(0, 64)    // output gain
  max1:i = table:i(1, 64)   // threshold level (RMS)
  comp1:i = table:i(2, 64)  // compression ratio below thr. level
  comp2:i = table:i(3, 64)  // compression ratio above thr. level
  del1:i = table:i(4, 64)   // delay time in sec.
  att:i = table:i(5, 64)    // RMS envelope attack speed
  dec:i = table:i(6, 64)    // RMS envelope decay speed
  frq1:i = table:i(7, 64)   // lowpass filter freq.
  max1 = max1 * 32768
  comp1 = comp1 - 1
  comp2 = comp2 - 1
  lvl:k init 0

  ad1:a, ad2:a soundin "beat1.aif" // sound input
  a1:a, a2:a soundin "beat1.aif", del1

  atmp:a = (a1 * a1 + a2 * a2) * 0.5
  ktmp:k = downsamp(atmp)
  atmp = tone(atmp, (ktmp > lvl ? att : dec))
  atmp = butterlp(atmp, frq1)
  lvl = downsamp(atmp)
  ktmp = sqrt(lvl < 0.25 ? 0.25 : lvl) / max1
  ktmp = (ktmp < 1 ? exp(log(ktmp) * comp1) : exp(log(ktmp) * comp2))

  outs ad1 * amp * ktmp, ad2 * amp * ktmp

endin
</CsInstruments>
<CsScore>
t 0.00 60.000

i 1 0.0000 1.8  // length in seconds

f 64 0 8 -2
    1.0      // output gain
    0.5      // threshold level (RMS)
    1.0      // compression ratio below thr. level
    1.0      // compression ratio above thr. level
    0.02     // time diff. between envelope and audio signal (sec.)
    100      // RMS envelope attack speed
    100      // RMS envelope decay speed
    25       // envelope lowpass filter frequency (Hz)

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
