<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-vector-piano-fm-modern.csd: Virtual Sound: A Piano Becomes FM
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 0, 1, "virtualsound_piano.wav", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 4097, 10, 1)

// vector.orc

instr 1
  k1:k = expseg:k(0.001, 0.001, 20000, 1, 20000, 3, 0.001)
  a1:a loscil k1, 220, 1, 220
  k2:k = expseg:k(0.001, 0.5, 0.001, 0.5, 20000, 3, 20000, 3, 0.001)
  a2:a = foscili(1, 1, 440, 220, 3, 2)
  outall (a1 + (a2 * k2)) / 32768
endin
</CsInstruments>
<CsScore>
// vector.sco
// ins act dur
i 1 0 5
</CsScore>
</CsoundSynthesizer>
