<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-ats-many-partials-modern.csd: ATS: Partials One by One
// Oscar Pablo Di Liscia, Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gS_ATS_file@global:S = "flute-A5.ats"   // ats file
gSine@global:i = ftgen(0, 0, 16384, 10, 1) // sine wave table

instr Master                            // call instr "Play" for each partial
  NumParts:i = p4                       // how many partials to synthesize
  dur:i = ATSinfo(gS_ATS_file, 7)       // get ats file duration

  iAmps:i[] = array(1, 0.1)             // array for even and odd partials
  iParts:i[] = genarray:i(1, NumParts)  // creates array [1, 2, ..., iNumParts]

  ndx:i = 0                             // initialize index
  // loop for number of elements in iParts array
  until ndx == NumParts do
  // call an instance of instr "Play" for each partial
  event_i "i", "Play", 0, p3, iAmps[ndx % 2], iParts[ndx], dur
  ndx += 1                              // increment index
  od                                    // end of do ... od block

  turnoff                               // turn this instrument off as job has been done
endin

instr Play
  iamp:i = p4                           // amplitude scaler
  par:i = p5                            // partial required
  dur:i = p6                            // ats file duration

  time:k = line:k(0, p3, dur)           // time pointer

  kfreq:k, kamp:k ATSread time, gS_ATS_file, par
  aamp:a = interp(kamp)                 // interpolate amplitude values
  afreq:a = interp(kfreq)               // interpolate frequency values
  aout:a = oscil3:a(aamp * iamp, afreq, gSine) // synthesize with amp scaling

  outall aout
endin
</CsInstruments>
<CsScore>
// strt dur number of partials
i "Master" 0 3 1
i .        + . 3
i .        + . 10
</CsScore>
</CsoundSynthesizer>
