<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-am-fades-in-modern.csd: Virtual Sound: The Sidebands Appear
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// am2.orc

instr 1
  env:k = linseg:k(0, p3, 0.488)          // envelope curve, raising from 0 to 5000
  mod:a = oscili:a(env, 1000, 1)          // determines a variation in the mod index
  car:a = oscili:a(0.488 + mod, 2000, 1)  // (index goes 0 to 1)
  outall car
endin
</CsInstruments>
<CsScore>
// am2.sco
i 1 0 4
</CsScore>
</CsoundSynthesizer>
