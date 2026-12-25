<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-simple-reverb-modern.csd: Simple Reverberator
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode simpleverb, a, apP
  ain:a, tail:i, mix:k xin
  fdbk:a init 0
  res1:a = nestedap(ain + fdbk * 0.4, 2, tail, 0.197 * tail, 0.31, 0.123 * tail, 0.21)
  res2:a = nestedap(res1 * 0.5, 2, tail, 0.1933 * tail, 0.21, 0.115 * tail, 0.11)
  fdbk = butterbp(res1, 1000, 20, 1)
  aout:a = ntrpol:a(res2, ain, mix)
  xout aout
endop

instr 1
  dry:k init 0.3  // Dry, 0 to 1
  ain:a = diskin2:a("drumloop.aif", 1, 0, 1)
  sig:a = simpleverb(ain, 3, dry)
  outs sig * 3.2, sig * 3.2
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
