<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-recursive-filter-modern.csd: A Filter inside a Filter
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode RecursiveFilter, a, ap
  setksmps 1               // need sr = kr
  ain:a, i1:i xin
  if (i1 > 7.5) goto fltr  // 8th order filter
  ain = RecursiveFilter(ain, i1 + 1)
fltr:
  tmp:a init 0
  tmp = tmp * 0.7 + ain * 0.3
  xout tmp
endop

instr 1
  a1:a = phasor:a(150)     // sawtooth wave
  a1 = RecursiveFilter(60000 * (0.5 - a1))
  a2:a = linseg:a(1, p3 * 0.7, 1, p3 * 0.1, 0, p3 * 0.2, 0)
  outall (a1 * a2) / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
