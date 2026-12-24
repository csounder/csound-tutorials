<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-delay1-modern.csd: One Sample of Delay Is a Filter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Menno Knevel 2021, after Russel Pinkston

instr 1                                // original sounds

  choice:i = p4
  if choice == 0 then
  aout:a = diskin2:a("beats.wav")
  else
  aout = rand:a(0.2)
  endif
  outs aout * 0.85, aout * 0.85

endin

instr 2                                // Finite Impulse Response (FIR) Filter

  choice:i = p4
  if choice == 0 then
  aout:a = diskin2:a("beats.wav")
  else
  aout = rand:a(0.2)
  endif

  del1:a = delay1(aout)                // delay 1 sample
  sig:a = (0.5 * aout) + (0.5 * del1)  // average 2 succesive inputs
  outs sig * 0.85, sig * 0.85

endin

instr 3                                // Finite Impulse Response (FIR) Filter

  choice:i = p4
  if choice == 0 then
  aout:a = diskin2:a("beats.wav")
  else
  aout = rand:a(0.2)
  endif

  del1:a = delay1(aout)                // delay 1 sample
  sig:a = (0.5 * aout) - (0.5 * del1)  // difference of 2 inputs
  outs sig * 0.85, sig * 0.85

endin

instr 4                                // Finite Impulse Response (FIR) Filter

  choice:i = p4
  if choice == 0 then
  aout:a = diskin2:a("beats.wav")
  else
  aout = rand:a(0.2)
  endif

  del1:a = delay1(aout)                // x(n - 1)
  del2:a = delay1(del1)                // x(n - 2)
  sig:a = (0.5 * aout) + (0.5 * del2)  // y(n) = .5x(n) + .5x(n - 2)
  outs sig * 0.85, sig * 0.85

endin

instr 5                                // Finite Impulse Response (FIR) Filter

  choice:i = p4
  if choice == 0 then
  aout:a = diskin2:a("beats.wav")
  else
  aout = rand:a(0.2)
  endif

  del1:a = delay1(aout)                // x(n - 1)
  del2:a = delay1(del1)                // x(n - 2)
  sig:a = (0.5 * aout) - (0.5 * del2)  // y(n) = .5x(n) - .5x(n - 2)
  outs sig * 0.85, sig * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 2 0
i 1 3 2 1
s
i 2 1 2 0
i 2 4 2 1
s
i 3 1 2 0
i 3 4 2 1
s
i 4 1 2 0
i 4 4 2 1
s
i 5 1 2 0
i 5 4 2 1
e
</CsScore>
</CsoundSynthesizer>
