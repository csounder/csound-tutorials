<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-peduto-strings-modern.csd: String Section
// Alfonso Peduto. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

wave:i = ftgen(1, 0, 4096, 10, 1, 0.5, 0.33, 0.25, 0.0, 0.1, 0.1, 0.1)

gsendL@global:a init 0
gsendR@global:a init 0

alwayson "reverber"
instr 1999  // the end
  event_i "e", 0, 11
endin

instr 1
  icps:i = cpsmidinn(p4)
  dur:i = 8
  dtn:k = jspline:k(0.05, 0.4, 0.8)
  note:i = icps
  kcps:k = transeg:k(note, dur * 0.3, 2, note - rnd(2), dur * 0.3, 2, note + rnd(2), dur * 0.4, 2, note - rnd(2))
  amp:i = 2
  ctrl:k = linseg:k(0, dur * 0.80, amp, dur * 0.20, 0)
  main:a = oscil:a(ctrl, kcps, 1)
  flat:a = oscil:a(ctrl, kcps - 0.25, 1)
  sharp:a = oscil:a(ctrl, kcps + 0.25, 1)
  sig:a = main + sharp + flat
  sig = butterlp(sig, (dur) * 10)
  kpan:k = rspline:k(0, 1, 0.01, 2)
  a1:a, a2:a pan2 sig, kpan
  outs a1 * 3.9, a2 * 3.9

  gsendL = gsendL + a1
  gsendR = gsendR + a2
endin

instr reverber
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 10000
  outs aL * 3.9, aR * 3.9
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 11  // stops after 11 seconds
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
