<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-moog-modern.csd: Minimoog Lead
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 1, "mandpluk.aiff", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 256, 1, "impuls20.aiff", 0, 0, 0)
Tab3@global:i = ftgen(3, 0, 256, 10, 1)  // sine

instr 1

  freq:k = cpspch(p4)
  filtq:k = p5
  filtrate:k = 0.0002
  vibf:k = 5
  vamp:k = 0.01
  // low volume is needed
  sig:a = moog(0.15, freq, filtq, filtrate, vibf, vamp, 1, 2, 3)
  outs sig * 0.84, sig * 0.84

endin
</CsInstruments>
<CsScore>
i 1 0 3 6.00 .1
i 1 + 3 6.05 .89
i 1 + 3 6.09 .50
e
</CsScore>
</CsoundSynthesizer>
