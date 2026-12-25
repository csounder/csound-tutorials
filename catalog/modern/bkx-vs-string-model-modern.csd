<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-vs-string-model-modern.csd: Virtual Sound: Two Strings
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 3
  frq:i = cpspch(p5)
  idel1:i = 1 / frq
  idel2:i = 1 / frq * p7
  amp:i = ampdbfs(p4)
  filt1:a init 0
  filt2:a init 0
  feed:i = p6
  kexc:k = linseg:k(1, 0.01, 0, p3 - 0.01, 0)
  aexc:a = rand:a(kexc)
  asum:a = aexc + filt1 * feed + filt2 * feed
  adel1:a = delay(asum, idel1)
  filt1 = tone(adel1, p8)
  adel2:a = delay(asum, idel2)
  filt2 = tone(adel2, p9)
  aout:a = (filt1 + filt2) * amp
  aout = atone(aout, 30)
  outall aout
endin
</CsInstruments>
<CsScore>
// phmod3.sco
// instrument 3: STROKEN PLATE
//ins act dur dB   pitch feed ratio fc1   fc2
i 3   0   3   -5.2 7     .5   1.02  18000 18000
i 3   +   .   .    7     .    1.07  .     .
i 3   +   .   .    7     .    1.11  .     .
i 3   +   .   .    7     .    1.17  .     .
i 3   +   .   .    7     .    1.27  .     .
i 3   +   .   .    7     .    1.47  .     .
i 3   +   .   .    7     .    1.77  .     .
i 3   +   .   .    7     .    1.87  .     .
i 3   +   .   .    7     .    2.17  .     .
</CsScore>
</CsoundSynthesizer>
