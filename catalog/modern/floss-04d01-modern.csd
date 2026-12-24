<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04d01-modern.csd: Ten Hertz of Vibrato
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // Sine wave for table 1

// written by Alex Hofmann (Mar. 2011)

instr 1
  Mod:a = poscil:a(10, 5, 1)           // 5 Hz vibrato with 10 Hz modulation-width
  Car:a = poscil:a(0.3, 440 + Mod, 1)  // -> vibrato between 430-450 Hz
  outs Car * 2.8, Car * 2.8
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
