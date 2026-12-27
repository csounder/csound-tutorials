<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-filters-from-a-table-modern.csd: Sixteen Filters and a Table
// Bhob Rainey. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gScale@global:i = ftgen(0, 0, 16, -2, 1, 0.2, 0.8, 0, 0.9, 0.1, 0.6, 0, 1, 0.3, 0.7, 0, 0.8, 0.2, 0.9, 0.4)
opcode filterBank, a, akkkiip
  sig:a, low:k, high:k, res:k, ifn:i, num:i, icount:i xin
  if icount > num goto out
  ain:a = filterBank(sig, low, high, res, ifn, num, icount + 1)
out:
  kcf:k = low + (((high - low) / num) * (icount - 1))
  kscale:k = table:k(icount - 1, ifn)
  abp:a = butterbp(sig, kcf, kcf * res)
  aout:a = ain + abp * kscale
  xout aout
endop

instr 1
  Low:k init 120                                 // Lowest filter, 50 to 1000
  High:k init 6000                               // Highest filter, 1500 to 12000
  Width:k init 0.06                              // Width, 0.01 to 0.5
  ain:a = diskin2:a("808loopMono.wav", 1, 0, 1)  // the live input
  aout:a = filterBank(ain, Low, High, Width, gScale, 16, 1)
  outs aout * 2, aout * 2
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
