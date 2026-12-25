<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-convolution-by-hand-modern.csd: Convolution, One Tap at a Time
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Convolution(ain:a, irt:i):a
  setksmps 1
  len:i = ftlen(irt)
  cnv:a = a(0)
  kk:k = ksmps
  a1:a delayr (len - 1) / sr
  while kk < len do
  cnv += deltapn(kk) * table(kk, irt)
  kk += 1
  od
  delayw ain
  xout cnv + ain * table(0, irt)
endop

giIR@global:i = ftgen(1, 0, 256, 7, 1, 20, 0, 30, 0.6, 2, 0, 70, 0.4, 2, 0, 60, -0.3, 2, 0, 70, 0) // a very short room
instr 1
  sig:a = diskin2:a("fox.wav", 1, 0, 1)
  cnv:a = Convolution(sig, giIR)
  outall (cnv * 0.12 * linenr:k(1, 0.02, 0.2, 0.01)) * 0.47
endin
</CsInstruments>
<CsScore>
i 1 0 5.5
e
</CsScore>
</CsoundSynthesizer>
