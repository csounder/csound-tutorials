<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-samplehold-modern.csd: Sample and Hold
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, -7, 1, 8, 1, 0, 0, 120, 0)  // Spike for trigger

instr 1         // Audio rate Sample1 & Hold
  setksmps 1

  level:i = p4  // Output level
  rate1:i = p5  // Start S&H rate
  rate2:i = p6  // End S&H rate

  rate:k = line:k(rate1, p3, rate2)
  ain:a = soundin("dl_break1.aif")
  gate:a = oscil:a(1, rate, 1)
  ash:a = samphold:a(ain, gate)

  outall ash * level

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Rate1 Rate2
i 1 0.00 1.47 1.00 5000  250
e
</CsScore>
</CsoundSynthesizer>
