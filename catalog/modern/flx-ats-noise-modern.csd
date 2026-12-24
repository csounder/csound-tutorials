<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-noise-modern.csd: ATS: the Noise Bands
// Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)
Tab2@global:i = ftgen(2, 0, 32, -2, 0, 100, 200, 300, 400, 510, 630, 770, 920, 1080, 1270, 1480, 1720, 2000, 2320, 2700, 3150, 3700, 4400, 5300, 6400, 7700, 9500, 12000, 15500, 20000)

instr 1
  tabc:i = p7                             // table with the 25 critical band frequency edges
  scal:i = 1                              // reson filter scaling factor
  amp:i = p4                              // amplitude scaler
  band:i = p5                             // energy band required
  if1:i = table:i(band - 1, tabc)         // lower edge
  if2:i = table:i(band, tabc)             // upper edge
  dif:i = if2 - if1
  icf:i = if1 + dif * 0.5                 // center frequency value
  ibw:i = icf * p6                        // bandwidth
  atsfile:i = p8                          // ats file name

  dur:i = ATSinfo(atsfile, 7)             // get duration

  time:k = line:k(0, p3, dur)             // time pointer

  ken:k = ATSreadnz(time, atsfile, band)  // get frequency and amplitude values
  anoise:a = gauss:a(1)
  aout:a = reson(anoise * sqrt(ken), icf, ibw, scal) // synthesize with scaling

  outall aout * amp
endin
</CsInstruments>
<CsScore>
// sine wave table
// the 25 critical bands edge's frequencies

// an ats file name

// a macro that synthesize the noise data along all the 25 critical bands

// ditto...original sound duration is 3.633 secs.
// stretched 300%
i 1 0 10.899 1 1  .05 2 "female-speech.ats"
i 1 . .      . 2  .   . "female-speech.ats"
i 1 . .      . 3  .   . .
i 1 . .      . 4  .   . .
i 1 . .      . 5  .   . .
i 1 . .      . 6  .   . .
i 1 . .      . 7  .   . .
i 1 . .      . 8  .   . .
i 1 . .      . 9  .   . .
i 1 . .      . 10 .   . .
i 1 . .      . 11 .   . .
i 1 . .      . 12 .   . .
i 1 . .      . 13 .   . .
i 1 . .      . 14 .   . .
i 1 . .      . 15 .   . .
i 1 . .      . 16 .   . .
i 1 . .      . 17 .   . .
i 1 . .      . 18 .   . .
i 1 . .      . 19 .   . .
i 1 . .      . 20 .   . .
i 1 . .      . 21 .   . .
i 1 . .      . 22 .   . .
i 1 . .      . 23 .   . .
i 1 . .      . 24 .   . .
i 1 . .      . 25 .   . .

e
</CsScore>
</CsoundSynthesizer>
