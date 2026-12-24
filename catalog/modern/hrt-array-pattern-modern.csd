<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-array-pattern-modern.csd: A Pattern in an Array
// Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSaw@global:i = ftgen(0, 0, 8192, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, 0.111)

instr 1
  kmetro:k = metro(5)
  kpattern:k[] = fillarray:k(30, 34, 37, 34)
  ndex:k init 0
  if kmetro == 1 then
  ndex += 1
  gfreq@global:k = cpsmidinn(kpattern[ndex % 4])
  endif

endin

instr 2
  sig:a = poscil:a(0dbfs * 0.1, gfreq, gSaw)
  sig = reson(sig, 100, 10)
  outs sig * 0.00056, sig * 0.00056
endin
</CsInstruments>
<CsScore>
i 1 0 10
i 2 0 10
e 11
</CsScore>
</CsoundSynthesizer>
