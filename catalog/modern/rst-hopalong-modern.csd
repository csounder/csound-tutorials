<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-hopalong-modern.csd: Hop Along the Fractal
// Christian Bacher. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode hopafunci(ix:i, iy:i, ia:i, ib:i, ic:i):(i, i)
  sign:i = signum:i(ix)
  ixx:i = iy - sign * sqrt(abs(ib * ix - ic))
  iyy:i = ia - ix
  xout ixx, iyy
endop

opcode hopafunc(kx:k, ky:k, ka:k, kb:k, kc:k):(k, k)
  sign:k = signum:k(kx)
  kxx:k = ky - sign * sqrt(abs(kb * kx - kc))
  kyy:k = ka - kx
  xout kxx, kyy
endop

opcode hopaoffset(sec:i, ia:i, ib:i, ic:i):(i, i)
  smps:i = sec * sr
  ik:i = 0
  ix:i = 0
  iy:i = 0
loop:
  ix, iy hopafunci ix, iy, ia, ib, ic
  loop_lt ik, 1, smps, loop
  xout ix, iy
endop

opcode ophopa(kx:k, ky:k, ka:k, kb:k, kc:k):(a, a, k, k)
  kcount:k = 0
  sig:a init 0
  sig2:a init 0
  while kcount < ksmps do
  kx, ky hopafunc kx, ky, ka, kb, kc
  fval:k = kx / 15
  fval2:k = ky / 15
  if fval > 1 || fval < -1 then
  fval = 0
  endif
  if fval2 > 1 || fval2 < -1 then
  fval2 = 0
  endif
  sig[kcount] = fval
  sig2[kcount] = fval2
  kcount = kcount + 1
  od
  xout sig, sig2, kx, ky
endop

instr 1
  ix:i, iy:i hopaoffset p7, p4, p5, p6

  kx:k init ix
  ky:k init iy

  outL:a, outR:a, kxx:k, kyy:k ophopa kx, ky, p4, p5, p6
  kx = kxx
  ky = kyy
  outL = dcblock(outL)
  outR = dcblock(outR)
  outL = dam(outL, 0.2, 0.1, 10, 0.01, 0.01)
  outR = dam(outR, 0.2, 0.1, 10, 0.01, 0.01)

  aL:a = clfilt(outL, 3000, 0, 2, 1)
  aR:a = clfilt(outR, 3000, 0, 2, 1)
  revR:a, revL:a reverbsc aR, aL, 0.6, 12000, 44100, 0.5, 1
  outR = revR + aR
  outL = revR + aL

  outs outL * 2.2, outR * 2.2
endin
</CsInstruments>
<CsScore>
// i1 0 300 0.01 0.01 0.1 0
// i1 0 300 0.01 0.01 0.25 0
// i1 0 300 0.01 0.02 0.08 0
// i1 0 300 0.81 0.12 1 10
// i1 0 300 0.11 0.12 0.5 10
// i1 0 180 0.01 0.08 -1 0
// i1 0 180 0.01 0.08 -0.5 0
//i1 0 180 -5.2 6.81 -3.2 0
i 1  0 36  0.01 0.02 -1   0
</CsScore>
</CsoundSynthesizer>
