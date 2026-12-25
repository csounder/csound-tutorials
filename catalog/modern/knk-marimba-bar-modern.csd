<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// knk-marimba-bar-modern.csd: Marimba Bar
// Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grvL@global:a init 0
grvR@global:a init 0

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

g_mpft1@global:i = ftgen(0, 0, 512, 5, 1, 512, 0.0001)  // used in marb UDO

// based on Iain McCurdy's uniform_wooden_bar from modeUDOs.csd, 2012
opcode marb(amp0:i, basfrq:i, iqp:i):a
  amp:i = amp0
  amp = amp * curve(basfrq / 600, 0.15)
  iq:i = 140

  ain:a = osciln(amp, iq * 1.6, g_mpft1, 1)
  mix:a init 0
  frq:k = basfrq * 1
  if sr / frq >= 3.1415927 then
  sig:a = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  frq = basfrq * 2.572
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  frq = basfrq * 4.644
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  frq = basfrq * 6.984
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  frq = basfrq * 9.723
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  frq = basfrq * 12
  if sr / frq >= 3.1415927 then
  sig = mode(ain, frq, iq * iqp)
  mix = mix + sig
  endif
  xout mix * amp * 0.166667
  clear mix
endop

instr 1
  cps:i = cpsmidinn(p4)
  amp:i = p5 / 127 * 0.4

  send:k init 0.15                                      // Reverb, 0 to 1
  sig:a = marb(amp * 2, cps, 1)
  aL:a = sig
  aR:a = sig
  outs aL * 0.57, aR * 0.57
  grvL = grvL + aL * send
  grvR = grvR + aR * send
endin

instr 99                                                // a hall for all the notes
  aL:a, aR:a reverbsc grvL, grvR, 0.8, 9000
  outs aL * 0.57, aR * 0.57
  clear grvL, grvR
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.8 60 90
i 1  0.4 0.8 64 75
i 1  0.8 0.8 67 85
i 1  1.2 1.2 72 80
i 1  1.8 0.8 71 100
i 1  2.2 0.8 67 90
i 1  2.6 0.8 65 75
i 1  3   1   62 85
i 1  3.6 3   60 80
i 1  3.6 3   64 100
i 1  3.6 3   67 90
i 1  3.6 3   76 75
i 99 0   9.1
e
</CsScore>
</CsoundSynthesizer>
