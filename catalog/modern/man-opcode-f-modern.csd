<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-opcode-f-modern.csd: Transpose, Then Stretch
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// example by Luis Salgueiro and joachim heintz

opcode Transpose, a, fk               // transpose a monophonic input signal through FFT.
  fsig:f, kInterval:k xin
  fScaled:f = pvscale(fsig, semitone(kInterval))
  Transposed:a = pvsynth(fScaled)
  xout Transposed
endop

opcode Stretch, f, ik
  iTab:i, Speed:k xin
  fStretch:f = pvstanal:f(Speed, 1, 1, iTab)
  xout fStretch
endop

gFox@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0)

instr 1
  Snd:a = diskin2:a("fox.wav")
  fSnd:f = pvsanal(Snd, 1024, 256, 1024, 1)
  Transposed:a = Transpose(fSnd, p4)  // p4 = transposition in semitones
  outall Transposed / 2
endin

instr 2
  fStretch:f = Stretch(gFox, transeg:k(1, p3, -3, 0))
  aStretch:a = pvsynth(fStretch)
  outall aStretch
endin
</CsInstruments>
<CsScore>
i 1 0 3 0
i 1 . . 7
i 1 . . 12
i 2 4 8
e
</CsScore>
</CsoundSynthesizer>
