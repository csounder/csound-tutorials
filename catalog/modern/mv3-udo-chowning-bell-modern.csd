<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-udo-chowning-bell-modern.csd: Chowning's Bell as an Opcode
// Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

opcode CHOWrebell(amp:k, note:k, func:i):a

  gfc2@global:i = ftgen(0, 0.0, 512, 7, 1, 512, 1)
  gfc3@global:i = ftgen(0, 0.0, 512, 7, 0.5, 512, 0.5)
  gfc4@global:i = ftgen(0, 0.0, 513, 7, 1, 512, 0, 1, 0)
  gfc5@global:i = ftgen(0, 0.0, 513, 7, 0, 512, 1, 1, 1)
  gfc6@global:i = ftgen(0, 0.0, 513, 7, 1, 256, 0, 256, 1, 1, 1)

  gate:k = linenr:k(amp, 0, 1.5, 0.01)
  pitch1:k = note
  pitch2:k = pitch1 * 1.001
  pitch3:k = pitch1 * 0.998
  modbase:i = (19 <= 5 ? 19 : 5)
  modmax:i = (19 <= 5 ? 5 : 19)
  ndxbase:i = (1 <= 2 ? 1 : 2)
  ndxmax:i = (1 <= 2 ? 2 : 1)
  modchg:k = oscil1i(0.00, (modmax - modbase), p3, gfc4)
  mod:k = modbase + modchg
  ndxchg:k = oscil1i(0.00, (ndxmax - ndxbase), 5, gfc5)
  ndx:k = ndxbase + ndxchg
  fm1:a = foscili((1 * 0.45), pitch1, 1, mod, ndx, func)
  fm2:a = foscili((1 * 0.35), pitch2, 1, mod, ndx, func)
  fm3:a = foscili((1 * 0.32), pitch3, 1, mod, ndx, func)
  fmttl:a = fm1 + fm2 + fm3
  osc1:a = poscil:a((1 * 0.45), pitch1, func)
  osc2:a = poscil:a((1 * 0.35), pitch2, func)
  osc3:a = poscil:a((1 * 0.32), pitch3, func)
  oscttl:a = osc1 + osc2 + osc3
  afm:a = fmttl - oscttl
  cfbase:i = (3000 <= 12000 ? 3000 : 12000)
  cfmax:i = (3000 <= 12000 ? 12000 : 3000)
  cfchg:k = oscil1i(0.00, (cfmax - cfbase), 5, gfc6)
  kcf:k = cfbase + cfchg
  bwbase:i = (100 <= 400 ? 100 : 400)
  bwmax:i = (100 <= 400 ? 400 : 100)
  bwchg:k = oscil1i(0.00, (bwmax - bwbase), 5, gfc6)
  kbw:k = bwbase + bwchg
  flt1:a = reson(afm, kcf, kbw, 1)
  flt2:a = reson(afm, (kcf * 0.9), (kbw * 1.11), 1)
  bal:a = balance((flt1 + flt2), afm)
  sig:a = envlpx:a(bal, 0.2, gfc5, (gfc5 * 0.39), gfc5, 1, 0.01)

  xout sig * gate

endop

instr 1

  iampmidi:i = 10000 * p5 / 127
  freq:i = cpsmidinn(p4)

  a1:a = CHOWrebell(iampmidi, freq, 1)

  outs a1 / 39010, a1 / 39010

endin
</CsInstruments>
<CsScore>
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
e
</CsScore>
</CsoundSynthesizer>
