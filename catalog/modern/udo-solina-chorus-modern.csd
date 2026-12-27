<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-solina-chorus-modern.csd: The Chorus of the Solina
// Steven Yi. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_solina_parabola@global:i = ftgen(0, 0, 65537, 19, 0.5, 1, 180, 1)
opcode sol_lfo_3(freq:k, amp:k):(a, a, a)
  aphs:a = phasor:a(freq)
  a0:a = tablei:a(aphs, g_solina_parabola, 1, 0, 1)
  a120:a = tablei:a(aphs, g_solina_parabola, 1, 0.333, 1)
  a240:a = tablei:a(aphs, g_solina_parabola, 1, -0.333, 1)
  xout (a0 * amp), (a120 * amp), (a240 * amp)
endop
opcode solina_chorus(Left:a, lfo_freq1:k, lfo_amp1:k, lfo_freq2:k, lfo_amp2:k):a
  imax:i = 100
  // ; slow lfo
  as1:a, as2:a, as3:a sol_lfo_3 lfo_freq1, lfo_amp1
  // ; fast lfo
  af1:a, af2:a, af3:a sol_lfo_3 lfo_freq2, lfo_amp2
  at1:a = limit(as1 + af1 + 5, 0.0, imax)
  at2:a = limit(as2 + af2 + 5, 0.0, imax)
  at3:a = limit(as3 + af3 + 5, 0.0, imax)
  a1:a = vdelay3(Left, at1, imax)
  a2:a = vdelay3(Left, at2, imax)
  a3:a = vdelay3(Left, at3, imax)
  xout (a1 + a2 + a3) / 3
endop

instr 1
  Slow:k init 0.18                              // Slow speed in Hz, 0.05 to 2
  SlowDepth:k init 0.6                          // Slow depth in ms, 0 to 4
  Fast:k init 6                                 // Fast speed in Hz, 1 to 12
  FastDepth:k init 0.2                          // Fast depth in ms, 0 to 2
  Mix:k init 0.75                               // Mix, 0 to 1
  ain:a = diskin2:a("drb-chords.wav", 1, 0, 1)  // the live input
  wet:a = solina_chorus(ain, Slow, SlowDepth, Fast, FastDepth)
  aout:a = ain * (1 - Mix) + wet * Mix
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
