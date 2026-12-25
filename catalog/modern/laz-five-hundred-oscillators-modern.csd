<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-five-hundred-oscillators-modern.csd: Resynthesis with 512 Oscillators
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode OscBnk, a, kiiio
  kp:k, ifa:i, iff:i, is:i, cnt:i xin
  if cnt < is - 1 then
  sig:a = OscBnk(kp, ifa, iff, is, cnt + 1)
  endif
  xout sig + oscili(port(table(k(cnt), ifa), 0.01), kp * table(k(cnt), iff))
endop
opcode StreamAnal(sig:a, ifa:i, iff:i, is:i):k
  fsig:f = pvsanal(sig, is * 2, is / 4, is * 2, 1)
  xout pvsftw(fsig, ifa, iff)
endop

goscs@global:i = 512
gfn1@global:i = ftgen(1, 0, goscs, 7, 0, goscs, 0)
gfn2@global:i = ftgen(2, 0, goscs, 7, 0, goscs, 0)
instr 1
  a1:a = diskin2:a("fox.wav", 1, 0, 1)
  kfl:k = StreamAnal(a1, 1, 2, goscs)
  a1 = OscBnk(p4, 1, 2, goscs)
  a2:a = OscBnk(p5, 1, 2, goscs)
  outall ((a1 + a2) * 0.6) * 0.68
endin
</CsInstruments>
<CsScore>
i 1 0   5.5 1   .75
i 1 5.5 5.5 1.5 1.26
e
</CsScore>
</CsoundSynthesizer>
