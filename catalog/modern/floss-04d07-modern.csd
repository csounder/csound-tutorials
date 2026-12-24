<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d07-modern.csd: Two Modulators Side by Side
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1
  Mod1:a = poscil:a(200, 700, 1)
  Mod2:a = poscil:a(1800, 290, 1)
  Sig:a = poscil:a(0.3, 440 + Mod1 + Mod2, 1)
  outs Sig * 2.8, Sig * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 3
</CsScore>
</CsoundSynthesizer>
