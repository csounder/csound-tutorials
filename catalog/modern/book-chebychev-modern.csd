<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-chebychev-modern.csd: One Sine, One Polynomial
// Erik Spjut. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32769, 10, 1)  // sinusoid
Tab2@global:i = ftgen(2, 0, 32769, 13, 1, 1, 0, 1)  // h0 = 0 h1 = 1

instr 1

  sig:a = oscili:a(16384, 440, 1)

  ahm:a = tablei:a(sig, 2)

  outall ahm * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
