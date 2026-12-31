<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04g08-plucked-modern.csd: Karplus and Strong in Six Lines
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  setksmps 1
  // delay time
  DelTm:i = 0.01
  // fill the delay line with either -1 or 1 randomly
  Dur:k = timeinsts()
  if Dur < DelTm then
  Fill:a = rand:a(1, 2, 1, 1)  // values 0-2
  Fill = floor(Fill) * 2 - 1   // just -1 or +1
  else
  Fill = 0
  endif
  // delay and feedback
  Ult:a init 0                 // last sample in the delay line
  Ult1:a init 0                // delayed by one sample
  Mean:a = (Ult + Ult1) / 2    // mean of these two
  Ult = delay(Fill + Mean, DelTm)
  Ult1 = delay1(Ult)
  outs (Ult * 0.85)*0.407, (Ult * 0.85)*0.407
endin
</CsInstruments>
<CsScore>
i 1 0 60
</CsScore>
</CsoundSynthesizer>
