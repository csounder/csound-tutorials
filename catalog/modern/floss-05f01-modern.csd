<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05f01-modern.csd: A Voice Times a Sine
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // sine

// written by Alex Hofmann (Mar. 2011)

instr 1  // Ringmodulation
  Sine1:a = poscil:a(0.8, p4, 1)
  Sample:a = diskin2:a("fox.wav", 1, 0, 1, 0, 32)
  outall Sine1 * Sample
endin
</CsInstruments>
<CsScore>
i 1 0 2 400
i 1 2 2 800
i 1 4 2 1600
i 1 6 2 200
i 1 8 2 2400
e
</CsScore>
</CsoundSynthesizer>
