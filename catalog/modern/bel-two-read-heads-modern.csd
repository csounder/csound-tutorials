<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bel-two-read-heads-modern.csd: Two Read Heads
// Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gi1@global:i = ftgen(1, 0, 4096, 2, 0)
gi2@global:i = ftgen(2, 0, 4096, 9, 0.5, 1, 0)

opcode PitchShifter(sig:a, psc:k, fdb:k, ifn:i, win:i):a
  setksmps 1

  len:i = ftlen(ifn)
  ihl:i = len / 2
  krp:k init 0
  kwp:k init 0
  awp:a = kwp

  bsdiff:k = abs(krp - kwp)

  if bsdiff > ihl then
  if krp > kwp then
  bsdiff = kwp + len - krp
  else
  bsdiff = krp + len - kwp
  endif
  endif

  env:k = table:k(bsdiff, win)

  as1:a = table:a(krp, ifn, 0, 0, 1)
  as2:a = table:a(krp, ifn, 0, ihl, 1)
  mix:a = as1 * env + as2 * (1 - env)
  tablew sig + mix * fdb, awp, ifn

  kwp = kwp + 1
  krp = krp + psc
  if kwp > len then
  kwp = 0
  endif
  if krp > len then
  krp = 0
  endif

  xout mix
endop

instr 1
  kShift:k init 0.5                      // Speed of the read heads, 0.25 to 2
  Feed:k init 0.5                        // Feedback, 0 to 0.95
  Mix:k init 0.6                         // Mix, 0 to 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  ashift:a = PitchShifter(ain, kShift, Feed, gi1, gi2)
  aout:a = ain * (1 - Mix) + ashift * Mix
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
