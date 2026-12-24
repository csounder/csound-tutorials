<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hist-risset-additive-synthesis-modern.csd: Partials from a Table, One Inside the Other
// Unknown author. From The Csound Catalog: Catalog 3.0: Historical. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Table that define harmonic number and strength of that harmonic
gtab1@global:i = ftgen(1, 0, 16, -2, 1, 1, 2, 0.8, 3, 0.6, 4, 0.4, 5, 0.2, 0, 0, 0, 0, 0, 0)
gtab2@global:i = ftgen(2, 0, 16, -2, 1, 1, 2, 0.9, 3, 0.8, 4, 0.7, 5, 0.6, 6, 0.5, 7, 0.4, 8, 0.3)
gtab2 = ftgen(3, 0, 16, -2, 1, 1, 2, 0.5, 3, 0.25, 4, 0.125, 5, 0.0625, 6, 0.03125, 0, 0, 0, 0)

g_sine@global:i = ftgen(0, 0, 65537, 10, 1)

opcode yi_add_table, a, ikko

  itable:i, env:k, pch:k, i_index:i xin

  tablesize:i = ftlen(itable)

  ifreq:i = tablei:i(i_index, itable)
  amp:i = tablei:i(i_index + 1, itable)

  kfreq:k = pch * ifreq

  if (amp > 0) then
  sig:a = oscil3:a(amp, kfreq, g_sine)
  else
  sig = 0
  endif

  kcount:k = 0
  env_local:k = env

loopStart:

  env_local = env_local * env

  loop_lt kcount, 2, i_index + 2, loopStart

  sig = sig * env_local

  aout:a = sig

  if (i_index < tablesize - 2) then
  nextsig:a = yi_add_table(itable, env, pch, i_index + 2)
  aout = aout + nextsig
  endif

  if (i_index == 0) then
  aout = balance(aout, sig)
  endif

  xout aout

endop

instr 1  // Example Instrument
  pch:i = cpspch(p4)
  amp:i = ampdb(p5)
  itab:i = p6

  env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)

  aout:a = yi_add_table(itab, env, pch)

  aout = aout * amp

  outs aout / 32768, aout / 32768
endin
</CsInstruments>
<CsScore>
i 1 0.0       8.5625   8.00 80 1
i 1 11.421875 8.5625   8.03 80 1
i 1 30.5625   9.78125  7.01 80 1
i 1 8.140625  9.78125  7.01 80 2
i 1 23.5      9.703125 7.03 80 2
i 1 1.078125  9.703125 7.03 80 3
i 1 17.84375  9.703125 8.00 80 3
e
</CsScore>
</CsoundSynthesizer>
