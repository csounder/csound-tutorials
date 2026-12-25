<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-tied-notes-modern.csd: Tied Notes that Glide
// Eduardo Moguillansky. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  dur:i = abs(p3)
  iamp:i = p4
  ipitch:i = p5
  tie:i = tival()

  if tie == 0 && p3 < 0 then
  // start note
  oldamp:i = 0
  oldpitch:i = ipitch
  endif
  aamp:a = cosseg:a(oldamp, dur, iamp)
  kpitch:k = linseg:k(oldpitch, dur, ipitch)
  sig:a = oscili:a(aamp, mtof(kpitch), -1, -1)
  outch 1, sig
  oldpitch = ipitch
  oldamp = iamp

endin
</CsInstruments>
<CsScore>
i 1.1 0 -2 0.4 66
i 1.1 2 -2 0.4 67
i 1.1 4 2  0   67
i 1.2 0 -2 0.4 60
i 1.2 2 -2 0.4 59
i 1.2 4 -2 0   59
</CsScore>
</CsoundSynthesizer>
