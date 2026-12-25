<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-violin-morphs-into-voice-modern.csd: From a Violin to a Voice
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Morph(as1:a, as2:a, ka:k, kf:k):a
  siz:i = 2048
  hop:i = siz / 8
  fs1:f = pvsanal(as1, siz, hop, siz, 1)
  fs2:f = pvsanal(as2, siz, hop, siz, 1)
  fsm:f = pvsmorph(fs1, fs2, ka, kf)
  xout pvsynth(fsm)
endop

instr 1
  a1:a = diskin2:a("violin.aif", p4, 0, 1)
  a2:a = diskin2:a("fox.wav", 1, 0, 1)
  ka:k = linseg:k(0, p3 * 0.2, 0, p3 * 0.6, 1, p3 * 0.2, 1)
  mor:a = Morph(a1, a2, ka, ka)
  outall (linenr:a(mor, 0.02, 0.2, 0.01)) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 11 1
e
</CsScore>
</CsoundSynthesizer>
