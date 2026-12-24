<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-strobe-modern.csd: A Stroboscope for Sound
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

instr 1
  PhsRate:k init 15.777                 // PhsRate
  SHrate:k init 6                       // SHrate
  SHTrig:k = metro(SHrate)              // train of triggers
  aphs:a = phasor:a(PhsRate)            // a phase vector moving from 0 - 1
  oct:a = samphold:a(aphs + 7, SHTrig)  // repeatedly sample and hold phasor
  sig:a = poscil:a(0.2, cpsoct(oct))    // sonify samp&hold signal
  outs sig * 4.2, sig * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
