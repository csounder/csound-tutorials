<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-pantest2-modern.csd: Equal Power Pan
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  // oscili       amplitude,frequency,gen function,[phase]

  osc:a = oscili:a(0.854, 80, 1)                    // interpolating oscilator

  panfreq:k = line:k(1, p3, 100)

  panctrl1:a = oscili:a(0.5, panfreq, 1, 0.707106)  // START oscili from 45¡ phase point in wavetable
  panoff:a = panctrl1 + 0.5                         // do not allow negative phase
  // display       apanoff,3

  outs osc * panoff, osc * (1 - panoff)
endin
</CsInstruments>
<CsScore>
// pantest.sco
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
