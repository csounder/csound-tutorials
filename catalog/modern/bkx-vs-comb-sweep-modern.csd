<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-comb-sweep-modern.csd: Virtual Sound: Hear the Teeth of a Comb
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// comb.orc
instr 1
  freq:k = line:k(10, p3, 10000)
  a1:a = oscili:a(0.0305, freq, 1)
  acomb:a = comb(a1, 0.5, 0.001)
  outall acomb
endin
</CsInstruments>
<CsScore>
// comb.sco
i 1 0 5
</CsScore>
</CsoundSynthesizer>
