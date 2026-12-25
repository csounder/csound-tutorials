<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-pitch-lock-modern.csd: A Pitch Tracker that Locks On
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

opcode Lp(sig:a, kf:k, kQ:k):a

  del1:a init 0
  del2:a init 0
  del3:a init 0
  del4:a init 0

  k1:k = changed(kf, kQ)

  if k1 > 0 then
  kK:k = tan(3.1415927 * kf / sr)
  ksq:k = kK * kK
  sqQ:k = ksq * kQ
  kN:k = sqQ + kK + kQ
  ka1:k = (2 * kQ * (ksq - 1)) / kN
  ka2:k = (sqQ - kK + kQ) / kN
  kb0:k = sqQ / kN
  kb1:k = 2 * kb0
  kb2:k = kb0
  endif

  res:a = biquad(sig, kb0, kb1, kb2, 1, ka1, ka2)
  xout res

endop

opcode Plltrack(sig:a, kd:k, kf:k, kq:k, klf:k, khf:k):(a, a)

  setksmps 1

  sig = butterhp(sig / 0dbfs, klf)
  sig = butterlp(sig, khf)
  sig = butterlp(sig, khf)
  sig = butterlp(sig, khf)

  aenv:a = butterlp(abs(sig), 10)

  kenv:k = downsamp(aenv)
  if kenv < 0.001 then
  sig = 0
  else
  sig = sig / aenv
  endif

  ace:a init 0
  cef:i = 0.99
  xm1:a = delay1(sig)
  ace = (1 - cef) * (sig + xm1) / 2 + cef * ace

  acos:a init 0
  asin:a init 0
  axd:a = ace * acos * kd * sr
  loc:a = ace * asin
  xd_lp:a = Lp(axd, kf, kq)
  afo:a = abs(2 * xd_lp)
  fosc:a = xd_lp + axd

  ax1:a init 0
  ax2:a init 1
  asin = ax1
  acos = ax2
  aoc:a = 2 * 3.1415927 * fosc / sr
  ac:a = cos(aoc)
  as:a = sin(aoc)
  ax1 = ac * asin + as * acos
  ax2 = -as * asin + ac * acos

  xout afo, loc
endop

instr 1

  // a1 diskin2 "pianoc2.wav", 1
  a1:a = diskin2:a("mu_oboeScale.aif", 1)
  // a1 diskin2 "mu_piano.aif", 1
  // a1 diskin2 "mu_fluteStone.aif", 1
  apitch:a, loc:a Plltrack a1, 0.1, 20, 1 / 3, 20, 1500
  sig:a = oscil3:a(0dbfs * 0.5, apitch, 1)

  outall sig

endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
