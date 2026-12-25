<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-delay-vibrato-modern.csd: Vibrato from a Moving Delay
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode Vibrato, a, akkkj
  sig:a, kf:k, kmin:k, kmax:k, ifn:i xin
  idel:i = 0.1
  im:i = 2 / sr
  km:k = kmin < kmax ? kmin : kmax
  kmx:k = kmax > kmin ? kmax : kmin
  kmx = (kmx < idel ? kmx : idel)
  km = (km > im ? km : im)
  wdth:k = kmx - km
  mod:a = oscili:a(wdth, kf, ifn)
  mod = (mod + wdth) / 2
  dmp:a delayr idel
  adel:a = deltap3(mod + km)
  delayw sig
  xout adel
endop

gSine@global:i = ftgen(1, 0, 16385, 10, 1)
gSaw@global:i = ftgen(2, 0, 16385, 7, -1, 16384, 1)
instr 1
  sig:a = diskin2:a("mu_oboeScale.aif", 1, p4, 1)
  vib:a = Vibrato(sig, p5, 0.002, p6, p7)
  outall linenr:a(vib, 0.02, 0.2, 0.01) * 0.8
endin
</CsInstruments>
<CsScore>
i 1 0 5 0 6  .0035 1
i 1 5 5 0 .7 .03   2
e
</CsScore>
</CsoundSynthesizer>
