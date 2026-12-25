<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-ring-reverb-modern.csd: Nested Allpass Reverberator
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode rescale(val:i, oldmin:i, oldmax:i, newmin:i, newmax:i):i

  oldrange:i = oldmax - oldmin
  newrange:i = newmax - newmin
  oldsize:i = val - oldmin

  xout (newrange / oldrange) * oldsize + newmin
endop

// a wrapper around a power curve really.
// ipower < 0.5 = convex fast to approach 1
// ipower > 0.5 - concave slow to approach 1
// expects ival to be between 0 - 1. Other values allowed, and might be useful...
// if ipower == 0.5 or 1.00 returns the value unchanged (straight line)
// defaults to a straight line.
opcode curve, i, ip
  val:i, power0:i xin
  power:i = power0

  if (power == 1) then
  power = 1
  elseif (power == 0.5) then
  power = 1
  elseif power > 0.5 then
  power = rescale(power, 0.5, 1.0, 1, 3.5)
  else
  power = power * 2
  endif

  xout val^power
endop

// a ringy reverb
opcode ringverb, a, apVp
  ain:a, tail:i, mix:k, depth:i xin
  fdbk:a init 0
  maxdepth:i = depth
  depmod:i = curve(tail / depth, 0.27765)
  depth1a:i = curve(tail * 0.197, 0.5 / maxdepth) * depmod
  depth2a:i = curve(tail * 0.1232, 0.5 / maxdepth) * depmod
  depth1b:i = curve(tail * 0.19311, 0.5 / maxdepth) * depmod
  depth2b:i = curve(tail * 0.116, 0.5 / maxdepth) * depmod
  res1:a = nestedap(ain + fdbk * 0.4, 2, maxdepth, depth1a, 0.31, depth2a, 0.21)
  res2:a = nestedap(res1 * 0.5, 2, maxdepth, depth1b, 0.21, depth2b, 0.11)
  fdbk = tone(res1, 7000 * mix)
  if depth > 1 then
  res3:a = ringverb(res1 * 0.9, tail, mix * 0.5, depth - 1)
  res2 = res2 + res3
  endif
  aout:a = ntrpol:a(res2, ain, mix)
  xout aout
endop

instr 1
  dry:k init 0.2  // Dry, 0 to 1
  ain:a = diskin2:a("drumloop.aif", 1, 0, 1)
  sig:a = ringverb(ain, 3, dry, 2)
  outs sig * 2.2, sig * 2.2
endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
