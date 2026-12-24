<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-reed-pipe-modern.csd: A Reed and a Pipe
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

siz:i = 16384
ifn:i = ftgen(1, 0, siz, -7, 0.8, 0.55 * siz, -1, 0.45 * siz, -1)

opcode LPdel(ifo:i, ifc:i):i
  ipi:i = 3.1415927
  theta:i = 2 * ipi * ifc / sr
  omega:i = 2 * ipi * ifo / sr
  ib:i = sqrt((2 - cos(theta))^2 - 1) - 2 + cos(theta)
  den:i = (1 + 2 * ib * cos(omega) + ib * ib)
  ire:i = (1.+ib + cos(omega) * (ib + ib * ib)) / den
  img:i = sin(omega) * (ib + ib * ib) / den
  xout -taninv2(img, ire) / omega
endop

opcode Reed(ain:a, kpr:k, kem:k, ifn:i):a
  apr:a = linsegr:a(0, 0.005, 1, p3, 1, 0.01, 0)
  sig:a = ain - apr * kpr - kem
  wsh:a = tablei:a(0.25 * sig, ifn, 1, 0.5)
  sig *= wsh
  xout sig
endop

opcode Ap(sig:a, ic:i):a
  setksmps 1
  aap:a init 0
  aap = ic * (sig - aap) + delay1(sig)
  xout aap
endop

opcode Pipe(amp:k, fun:i, ipr:i, off:i, ifc:i):a
  wg2:a init 0
  aap:a init 0
  fun *= 2
  ifc = fun * ifc
  lpd:i = LPdel(fun, ifc)
  des:i = sr / fun
  dtt:i = int(des - lpd)
  frc:i = des - (dtt + lpd)
  ic:i = (1 - frc) / (1 + frc)
  wg1:a delayr dtt / sr
  fdb:a = Ap(tone(wg1, ifc), ic)
  delayw Reed(-fdb, ipr, off, 1)
  xout dcblock2(wg1 * amp)
endop

instr 1
  sig:a = Pipe(p4, p5, p6, p7, p8)
  outall sig / 9102
endin
</CsInstruments>
<CsScore>
i 1 0 1 10000 440 0.7 0.7 6
i 1 + 1 10000 880 0.9 0.7 5
i 1 + 1 10000 660 0.7 0.7 4.5
i 1 + 1 10000 550 0.8 0.6 3
i 1 + 1 10000 440 0.7 0.6 3.5
</CsScore>
</CsoundSynthesizer>
