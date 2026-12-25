<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-am-modern.csd: Virtual Sound: Amplitude Modulation
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  bimod:a = oscili:a(0.443, 200, 1)  // abimod oscillates between 5000 and -5000
  unimod:a = bimod + 0.443           // add an offset of 5000, to get a unipolar
  // modulator (aunimod oscillates between 0
  // and 10000)
  car:a = oscili:a(unimod, 800, 1)   // carrier: amplitude is controlled with the
  // unipolar oscillation
  outall car
endin
</CsInstruments>
<CsScore>
// am.sco
i 1 0 3
</CsScore>
</CsoundSynthesizer>
