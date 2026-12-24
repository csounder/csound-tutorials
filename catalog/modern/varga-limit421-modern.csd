<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-limit421-modern.csd: Limiter for One Band
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = table:i(0, 64)   // output gain
  HPf:i = table:i(1, 64)   // min. freq.
  LPf:i = table:i(2, 64)   // max. freq.
  max1:i = table:i(3, 64)  // max. level
  ampx:i = table:i(4, 64)  // compressed band gain
  del1:i = table:i(5, 64)  // delay time in sec.
  dec1:i = table:i(6, 64)  // decay speed
  att1:i = table:i(7, 64)  // attack speed
  frq1:i = table:i(8, 64)  // lowpass filter freq.
  max1 = max1 * 32768
  lv01:k init 0

  d1x:a = soundin("dl_break1.aif") // sound input
  ad1:a = butterhp(d1x, HPf)
  ad1 = butterlp(ad1, LPf)
  d1x = d1x - ad1
  a1x:a = soundin("dl_break1.aif", del1)
  a1:a = butterhp(a1x, HPf)
  a1 = butterlp(a1, LPf)

  klx:k = downsamp(abs(a1))
  tmp:k = (klx > lv01 ? dec1 : att1)
  lv01 = lv01 + (klx - lv01) * tmp
  al1:a = upsamp(lv01)
  al1 = butterlp(al1, frq1)
  lv01x:k = downsamp(al1)

  a1 = (lv01x < max1 ? ad1 : ad1 * max1 / lv01x)

  outall ((ampx * a1 + d1x) * amp) * 0.85

endin
</CsInstruments>
<CsScore>
t 0.00 60.000

i 1 0.0000 1.5  // length in seconds

f 64 0 16 -2
    1.0      // output gain
    10       // min. frequency
    21000    // max. frequency
    0.5      // max. level
    1.0      // compressed band gain
    0.02     // time diff. between envelope and audio signal (sec.)
    0.01     // envelope decay speed (0..1)
    0.0001   // envelope attack speed
    25       // envelope lowpass filter frequency (Hz)

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
