<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-phase-bender-modern.csd: The Bent Phase
// Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  kd:k = oscili:k(0.5, 2) + 0.5
  kv:k = oscili:k(0.5, 1.5) + 0.5
  aph:a = vps(phasor(p5), kd, kv)
  sig:a = p4 * tablei:a(aph, -1, 1, 0.25, 1)
  sig = (linenr(sig, 0.1, 0.1, 0.01))
  outs sig, sig
endin
</CsInstruments>
<CsScore>
i 1 0 10 0.5 110
</CsScore>
</CsoundSynthesizer>
