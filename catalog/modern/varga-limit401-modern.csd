<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-limit401-modern.csd: Limiter
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = table:i(0, 64)   // output gain
  max1:i = table:i(1, 64)  // max. level
  del1:i = table:i(2, 64)  // delay time in sec.
  dec1:i = table:i(3, 64)  // decay speed
  att1:i = table:i(4, 64)  // attack speed
  frq1:i = table:i(5, 64)  // lowpass filter freq.
  max1 = max1 * 32768
  lv01:k init 0

  ad1:a = soundin("dl_break1.aif") // sound input
  a1:a = soundin("dl_break1.aif", del1)

  klx:k = downsamp(abs(a1))
  tmp:k = (klx > lv01 ? dec1 : att1)
  lv01 = lv01 + (klx - lv01) * tmp
  al1:a = upsamp(lv01)
  al1 = butterlp(al1, frq1)
  lv01x:k = downsamp(al1)

  a1 = (lv01x < max1 ? ad1 : ad1 * max1 / lv01x)

  outall (a1 * amp) * 0.6

endin
</CsInstruments>
<CsScore>
t 0.00 60.000

i 1 0.0000 1.5  // length in seconds

f 64 0 8 -2
    1.4      // output gain
    0.5      // max. level
    0.02     // time diff. between envelope and audio signal (sec.)
    0.01     // envelope decay speed (0..1)
    0.0001   // envelope attack speed
    25       // envelope lowpass filter frequency (Hz)

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
