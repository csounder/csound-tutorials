<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bowed-string-modern.csd: Bowed String, Partial by Partial
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab100@global:i = ftgen(100, 0, 16, -2, 1, 1, 0, 0, 1, 0, 1, 0, 1, 1, 1, 0, 0, 0, 1, 1)
Tab103@global:i = ftgen(103, 0, 2, -2, 1, 1)
Tab200@global:i = ftgen(200, 0, 16, -2, 1, 0.5, 1, 1, 1, 1, 1, 1, 1, 1, 1.5, 1, 1, 1, 2, 1)
Tab201@global:i = ftgen(201, 0, 256, -7, 1.059, 256, 1)
Tab202@global:i = ftgen(202, 0, 16, -2, 1, 1, 1.059, 1, 0.998, 1, 1, 1, 1.2, 1, 1, 1, 1, 1, 1, 1)
Tab203@global:i = ftgen(203, 0, 16, -2, 1, 0.999, 1.059, 1, 0.998, 1.059, 1, 0.98, 1.2, 1, 1, 1.1, 0.98, 1, 1, 1)
Tab204@global:i = ftgen(204, 0, 16, -2, 1, 0.999, 1.001, 1, 0.998, 1.001, 1, 0.98, 1.001, 1, 1, 1, 1, 1, 1, 1)

// Instruments

// F-Tables

// F-tables
gtemp@global:i = ftgen(1, 0, 2^16, 10, 1)
gtemp = ftgen(2, 0, 2^16, -7, -1, 2^15, 1, 2^15, -1)

opcode Additive_Body(freq:k, mod:k, n_harmonics:i, body:i, pch_table:i, i_index:i):a

  // Frequency for this voice
  this_freq:k = freq * (i_index + 1)

  // Apply tuning transfer function
  curve:k = expcurve(this_freq / 22050, 0.5)
  pch:k = tablei:k(curve, pch_table, 1, 0, 0)
  this_freq = this_freq * pch

  // Frequency modulation
  this_freq = this_freq + this_freq * mod

  // Amplitude transfer function
  amp:k = tablei:k(this_freq / 22050, body, 1, 0, 0)

  // Generate this voice
  a1:a = oscil:a(1 / (i_index + 1) * amp, this_freq, 1, 0)

  // Recursive oscillator
  a2:a init 0

  if (i_index < n_harmonics - 1 && i(this_freq) < 16000) then
  a2 = Additive_Body(freq, mod, n_harmonics, body, pch_table, i_index + 1)
  endif

  xout a1 + a2
endop

instr 1
  dur:i = p3           // Duration
  amp:i = p4           // Amplitude
  ipch:i = cpspch(p5)  // Pitch in octave point pitch-class
  body:i = p6          // Additive body amplitude table
  pch_table:i = p7     // Additive body tuning table
  ipan:i = p8          // Pan position

  // Pitch vibrato
  k2:k = linsegr:k(0, 0.4, 0, 0.7, 1, 1, 1, 1, 0.3, 0.01, 1)
  klfo:k = oscil:k(k2, 4.8 + rnd(0.4), 2)
  krand:k = randh:k(rnd(0.9) + 0.1, 0.125 + rnd(0.25))
  kvibrato:k = (klfo + krand) * (0.003 + rnd(0.007))

  // Pitch
  kpch:k = linseg:k(2^(-2 / 12), 0.1, 2^(0 / 12), 0.001, 2^(0 / 12))

  // Generate audio
  a1:a = Additive_Body(ipch, kvibrato + kpch, 32, body, pch_table, 0)

  // Amp
  env:a = linsegr:a(0, 0.205, 0.2, 0.1, 0.5, 2, 0.333, 0.2, 0)
  sig:a = a1 * env * amp
  outs sig * sqrt(1 - ipan), sig * sqrt(ipan)
endin
</CsInstruments>
<CsScore>
// Instruments

t 0 30

// Transfer functions
f 101 0 [2 ^ 11] 21 3 1
f 102 0 [2 ^ 11] 21 3 1

i 1 0 0.125 1    5.00 102 204 0.25
i 1 + .     .    5.03 .   .   .
i 1 + .     .    5.07 .   .   .
i 1 + .     .    5.09 .   .   .
i 1 + .     .    6.00 .   .   .
i 1 + .     .    6.03 .   .   .
i 1 + 1     0.86 6.07 .   .   .
i 1 + .     .    6.09 .   .   .
i 1 + .     .    7.00 .   .   .
i 1 + .     .    7.03 .   .   .
i 1 + .     .    7.07 .   .   .
i 1 + .     .    7.09 .   .   .
i 1 + .     .    8.00 .   .   .
i 1 + .     .    8.03 .   .   .
i 1 + .     .    8.07 .   .   .
i 1 + .     .    8.09 .   .   .
i 1 + .     .    9.00 .   .   .
i 1 + 1.25  .    9.03 .   .   .
i 1 + 2     .    9.07 .   .   .

i 1 0 3 0.75 7.00 101 202 0.75
i 1 + 1 1    6.09 .   .   .
i 1 + 3 .    7.00 .   .   .
i 1 + 1 .    6.10 .   .   .
i 1 + 3 .    6.09 .   .   .
i 1 + 4 .    6.00 .   .   .
</CsScore>
</CsoundSynthesizer>
