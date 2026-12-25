<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-sawtooth-by-shaping-modern.csd: A Sawtooth out of a Square
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(1, 0, 16385, 10, 1)
gTanh@global:i = ftgen(2, 0, 16385, "tanh", -157, 157)  // the transfer function: tanh
gScl@global:i = ftgen(3, 0, 8193, 4, 2, 1)              // keeps the level even

opcode Waveshape(amp:k, kf:k, ndx:k, itf:i, igf:i):a
  asin:a = oscili:a(0.5 * ndx, kf)
  wsh:a = tablei:a(asin, itf, 1, 0.5)
  scl:k = tablei:k(ndx, igf, 1)
  xout wsh * amp * scl
endop

opcode Sawtooth(amp:k, kf:k, ndx:k, itf:i, igf:i):a
  mod:a = oscili:a(1, kf, -1, 0.25)
  asq:a = Waveshape(amp * 0.5, kf, ndx, itf, igf)
  xout asq * (mod + 1)
endop

instr 1
  ndx:k = expseg:k(0.02, p3 * 0.4, 0.6, p3 * 0.6, 0.03)
  sig:a = Sawtooth(p4, p5, ndx, gTanh, gScl)
  outall linenr:a(dcblock2(sig), 0.01, 0.2, 0.01)
endin
</CsInstruments>
<CsScore>
i 1 0 3 .4 110
i 1 3 3 .4 146.8
i 1 6 3 .4 98
i 1 9 5 .4 55
e
</CsScore>
</CsoundSynthesizer>
