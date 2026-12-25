<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-declick-modern.csd: Declick
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode declick(ain:a):a

  env:a = linseg:a(0, 0.02, 1, p3 - 0.05, 1, 0.02, 0, 0.01, 0)

  xout ain * env  // apply envelope and write output

endop

instr 1
  sig:a = diskin:a("sp_hellorcb.aif", 1)
  adeclick:a = declick(sig)
  outall adeclick * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
