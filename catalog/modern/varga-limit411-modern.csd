<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-limit411-modern.csd: Two Limiters in a Row
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:i = table:i(0, 64)   // output gain
  max1:i = table:i(1, 64)  // 1. max. level 1st limiter
  del1:i = table:i(2, 64)  // 1. delay time in ms
  dec1:i = table:i(3, 64)  // 1. decay speed
  att1:i = table:i(4, 64)  // 1. attack speed
  frq1:i = table:i(5, 64)  // 1. lowpass filter freq.
  max2:i = table:i(6, 64)  // 2. max. level 2nd limiter
  del2:i = table:i(7, 64)  // 2. delay time in ms
  dec2:i = table:i(8, 64)  // 2. decay speed
  att2:i = table:i(9, 64)  // 2. attack speed
  frq2:i = table:i(10, 64) // 2. lowpass filter freq.
  a1:a = soundin("dl_break1.aif") // sound input

  i001:i = 32768
  del1 = del1 * 0.001
  del2 = del2 * 0.001
  max1 = max1 * i001
  max2 = max2 * i001
  lv01:k init 0
  lv02:k init 0

  ad1:a = delay(a1, del1)  // 1. limiter

  lx1:k = downsamp(abs(a1))
  klx:k = lx1
  lv01 = (klx > lv01 ? lv01 + (klx - lv01) * dec1 : lv01 + (klx - lv01) * att1)
  al1:a = upsamp(lv01)
  al1 = butterlp(al1, frq1)
  lv01x:k = downsamp(al1)

  a1 = (lv01x < max1 ? ad1 : ad1 * max1 / lv01x)

  ad1 = delay(a1, del2)    // 2. limiter

  lx1 = downsamp(abs(a1))
  klx = lx1
  lv02 = (klx > lv02 ? lv02 + (klx - lv02) * dec2 : lv02 + (klx - lv02) * att2)
  al1 = upsamp(lv02)
  al1 = butterlp(al1, frq2)
  lv02x:k = downsamp(al1)

  ad1 = (lv02x < max2 ? ad1 : ad1 * max2 / lv02x)

  outall (ad1 * amp) * 0.6

endin
</CsInstruments>
<CsScore>
t 0.00 60.000

i 1 0.0000 1.5  // length in seconds

f 64 0 16 -2
    1.4      // output gain
    0.6      // 1. max. level 1st limiter
    20       // 1. delay time in ms
    0.01     // 1. decay speed (0..1)
    0.0001   // 1. attack speed
    25       // 1. lowpass filter freq.
    0.6      // 2. max. level 2nd limiter
    2.5      // 2. delay time in ms
    0.5      // 2. decay speed (0..1)
    0.0025   // 2. attack speed
    200      // 2. lowpass filter freq.

0 0 0 0 0

e  // END OF SCORE
</CsScore>
</CsoundSynthesizer>
