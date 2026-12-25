<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-fm-strings-modern.csd: FM Strings
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

g_altfm@global:i = ftgen(0, 0, 17, 2, 0, 0.2, 0.3, 0.8, 1.0, 0.8, 0.5, 0.2, 0, -0.3, -0.5, -0.8, -1.0, -0.9, -0.7, -0.3, 0) // casio

opcode stringsfm, a, kkjj
  amp:k, fqc:k, noisdur0:i, ntens0:i xin
  noisdur:i = noisdur0
  ntens:i = ntens0
  dur:i = abs(p3)
  tie:i = tival()
  reverse:i = 0
  if (tie == 1) then
  ntens = 0
  noisdur = 0
  else
  if (ntens == -1) then
  ntens = 3
  else
  if (ntens < 0) then
  reverse = 1
  ntens = abs(ntens)
  endif
  ntens *= 10
  endif
  if (noisdur == -1) then
  noisdur = limit:i(dur * 0.08, 0.05, 0.1)
  else
  noisdur = limit:i(dur * noisdur, 0.08, dur)
  endif
  endif
  // intens = (intens == -1 ? 3 : (intens * 10))
  ndx1:k = 7.5 / log(fqc)
  ndx2:k = 15 / sqrt(fqc)
  ndx3:k = 1.25 / sqrt(fqc)

  trans:k = linseg:k((reverse == 1 ? 0.1 : ntens), noisdur, (reverse == 1 ? ntens : 0.1), 1, 0.1)

  anoise:a = pinker()
  ttack:a = oscil:a(anoise * trans * 0.3 * amp, fqc * 8)
  vibamp:k = linseg:k(0, dur * 0.3, 0, dur * 0.4, 0.009, dur * 0.3, 0)
  vibfrq:k = linseg:k(0, dur * 0.3, 5, dur * 0.7, 3)
  vib:k = vibr(vibamp, vibfrq, -1)

  mod1:a = oscil:a(fqc * (ndx1 + trans), fqc * 1.007, -1, (tie == 1 ? -1 : 0))
  mod2:a = oscil:a(fqc * 3 * (ndx2 + trans), fqc * 2.01, -1, (tie == 1 ? -1 : 0))
  mod3:a = oscil:a(fqc * 4 * (ndx3 + trans), fqc * 5, -1, (tie == 1 ? -1 : 0))
  sig:a = oscili:a(amp, (fqc + mod1 + mod2 + mod3) * (1 + vib), g_altfm, (tie == 1 ? -1 : 0))
  sig2:a = sig * ttack
  sig = (sig + ttack) * linseg(tie, limit(dur * 0.1, 0.05, 0.1), 1, dur, 1)

  xout sig * 0.8
endop

instr 1
  icps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15                                        // Reverb, 0 to 1
  env:k = linen:k(amp, 0.25, p3, 0.4)
  kcps:k init icps
  sig:a = stringsfm(env, kcps)
  aL:a = sig
  aR:a = sig
  outs aL, aR
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                                  // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL, aR
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
