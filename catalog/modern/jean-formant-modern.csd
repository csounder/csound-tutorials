<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-formant-modern.csd: A Filter That Speaks Vowels
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 125, -23, "formfilt_freq.ftable")
Tab2@global:i = ftgen(2, 0, 125, -23, "formfilt_amp.ftable")
Tab3@global:i = ftgen(3, 0, 125, -23, "formfilt_bw.ftable")
Tab4@global:i = ftgen(4, 0, 128, -23, "formfilt_reg.ftable")
Tab5@global:i = ftgen(5, 0, 32, -23, "formfilt_vowel.ftable")

opcode m_formant(note:k, keytrack:k, ain:a, resonance:k, register:k, vowel:k, fnfreq:i, fnamp:i, fnbw:i, fntrack:i, fnvowel:i):a

  // Only process the audio if resonance not 0
  if (resonance != 0) then
  // Find register index
  tmpreg:k = register + (note * keytrack)
  realreg:k = limit:k(tmpreg, 1, 128)

  // Find vowel indices
  // ktmpvowel = (kvowel / 8) + 1
  tmpvowel:k = vowel
  lovowel:k = floor(tmpvowel)
  hivowel:k = lovowel + 1
  fracvowel:k = frac(tmpvowel)

  // Retrieve register and vowel lookup values
  truereg:k = table:k(realreg, fntrack, 0, 0, 0)
  lotruereg:k = floor(truereg)
  hitruereg:k = lotruereg + 1
  fractruereg:k = frac(truereg)

  lotruevowel:k = table:k(lovowel, fnvowel, 0, 0, 0)
  hitruevowel:k = table:k(hivowel, fnvowel, 0, 0, 0)

  // Retrieve low vowel from low register
  llvowel1:k = table:k((lotruevowel * 25 + lotruereg * 5) + 1, fnfreq, 0, 0, 0)
  llvowel2:k = table:k((lotruevowel * 25 + lotruereg * 5) + 2, fnfreq, 0, 0, 0)
  llvowel3:k = table:k((lotruevowel * 25 + lotruereg * 5) + 3, fnfreq, 0, 0, 0)
  llvowel4:k = table:k((lotruevowel * 25 + lotruereg * 5) + 4, fnfreq, 0, 0, 0)
  llvowel5:k = table:k((lotruevowel * 25 + lotruereg * 5) + 5, fnfreq, 0, 0, 0)
  llamp1:k = table:k((lotruevowel * 25 + lotruereg * 5) + 1, fnamp, 0, 0, 0)
  llamp2:k = table:k((lotruevowel * 25 + lotruereg * 5) + 2, fnamp, 0, 0, 0)
  llamp3:k = table:k((lotruevowel * 25 + lotruereg * 5) + 3, fnamp, 0, 0, 0)
  llamp4:k = table:k((lotruevowel * 25 + lotruereg * 5) + 4, fnamp, 0, 0, 0)
  llamp5:k = table:k((lotruevowel * 25 + lotruereg * 5) + 5, fnamp, 0, 0, 0)
  llbw1:k = table:k((lotruevowel * 25 + lotruereg * 5) + 1, fnbw, 0, 0, 0)
  llbw2:k = table:k((lotruevowel * 25 + lotruereg * 5) + 2, fnbw, 0, 0, 0)
  llbw3:k = table:k((lotruevowel * 25 + lotruereg * 5) + 3, fnbw, 0, 0, 0)
  llbw4:k = table:k((lotruevowel * 25 + lotruereg * 5) + 4, fnbw, 0, 0, 0)
  llbw5:k = table:k((lotruevowel * 25 + lotruereg * 5) + 5, fnbw, 0, 0, 0)

  // Retrieve low register, high vowel
  lhvowel1:k = table:k((hitruevowel * 25 + lotruereg * 5) + 1, fnfreq, 0, 0, 0)
  lhvowel2:k = table:k((hitruevowel * 25 + lotruereg * 5) + 2, fnfreq, 0, 0, 0)
  lhvowel3:k = table:k((hitruevowel * 25 + lotruereg * 5) + 3, fnfreq, 0, 0, 0)
  lhvowel4:k = table:k((hitruevowel * 25 + lotruereg * 5) + 4, fnfreq, 0, 0, 0)
  lhvowel5:k = table:k((hitruevowel * 25 + lotruereg * 5) + 5, fnfreq, 0, 0, 0)
  lhamp1:k = table:k((hitruevowel * 25 + lotruereg * 5) + 1, fnamp, 0, 0, 0)
  lhamp2:k = table:k((hitruevowel * 25 + lotruereg * 5) + 2, fnamp, 0, 0, 0)
  lhamp3:k = table:k((hitruevowel * 25 + lotruereg * 5) + 3, fnamp, 0, 0, 0)
  lhamp4:k = table:k((hitruevowel * 25 + lotruereg * 5) + 4, fnamp, 0, 0, 0)
  lhamp5:k = table:k((hitruevowel * 25 + lotruereg * 5) + 5, fnamp, 0, 0, 0)
  lhbw1:k = table:k((hitruevowel * 25 + lotruereg * 5) + 1, fnbw, 0, 0, 0)
  lhbw2:k = table:k((hitruevowel * 25 + lotruereg * 5) + 2, fnbw, 0, 0, 0)
  lhbw3:k = table:k((hitruevowel * 25 + lotruereg * 5) + 3, fnbw, 0, 0, 0)
  lhbw4:k = table:k((hitruevowel * 25 + lotruereg * 5) + 4, fnbw, 0, 0, 0)
  lhbw5:k = table:k((hitruevowel * 25 + lotruereg * 5) + 5, fnbw, 0, 0, 0)

  // Retrieve high register, low vowel
  hlvowel1:k = table:k((lotruevowel * 25 + hitruereg * 5) + 1, fnfreq, 0, 0, 0)
  hlvowel2:k = table:k((lotruevowel * 25 + hitruereg * 5) + 2, fnfreq, 0, 0, 0)
  hlvowel3:k = table:k((lotruevowel * 25 + hitruereg * 5) + 3, fnfreq, 0, 0, 0)
  hlvowel4:k = table:k((lotruevowel * 25 + hitruereg * 5) + 4, fnfreq, 0, 0, 0)
  hlvowel5:k = table:k((lotruevowel * 25 + hitruereg * 5) + 5, fnfreq, 0, 0, 0)
  hlamp1:k = table:k((lotruevowel * 25 + hitruereg * 5) + 1, fnamp, 0, 0, 0)
  hlamp2:k = table:k((lotruevowel * 25 + hitruereg * 5) + 2, fnamp, 0, 0, 0)
  hlamp3:k = table:k((lotruevowel * 25 + hitruereg * 5) + 3, fnamp, 0, 0, 0)
  hlamp4:k = table:k((lotruevowel * 25 + hitruereg * 5) + 4, fnamp, 0, 0, 0)
  hlamp5:k = table:k((lotruevowel * 25 + hitruereg * 5) + 5, fnamp, 0, 0, 0)
  hlbw1:k = table:k((lotruevowel * 25 + hitruereg * 5) + 1, fnbw, 0, 0, 0)
  hlbw2:k = table:k((lotruevowel * 25 + hitruereg * 5) + 2, fnbw, 0, 0, 0)
  hlbw3:k = table:k((lotruevowel * 25 + hitruereg * 5) + 3, fnbw, 0, 0, 0)
  hlbw4:k = table:k((lotruevowel * 25 + hitruereg * 5) + 4, fnbw, 0, 0, 0)
  hlbw5:k = table:k((lotruevowel * 25 + hitruereg * 5) + 5, fnbw, 0, 0, 0)

  // Retrieve high register, high vowel
  hhvowel1:k = table:k((hitruevowel * 25 + hitruereg * 5) + 1, fnfreq, 0, 0, 0)
  hhvowel2:k = table:k((hitruevowel * 25 + hitruereg * 5) + 2, fnfreq, 0, 0, 0)
  hhvowel3:k = table:k((hitruevowel * 25 + hitruereg * 5) + 3, fnfreq, 0, 0, 0)
  hhvowel4:k = table:k((hitruevowel * 25 + hitruereg * 5) + 4, fnfreq, 0, 0, 0)
  hhvowel5:k = table:k((hitruevowel * 25 + hitruereg * 5) + 5, fnfreq, 0, 0, 0)
  hhamp1:k = table:k((hitruevowel * 25 + hitruereg * 5) + 1, fnamp, 0, 0, 0)
  hhamp2:k = table:k((hitruevowel * 25 + hitruereg * 5) + 2, fnamp, 0, 0, 0)
  hhamp3:k = table:k((hitruevowel * 25 + hitruereg * 5) + 3, fnamp, 0, 0, 0)
  hhamp4:k = table:k((hitruevowel * 25 + hitruereg * 5) + 4, fnamp, 0, 0, 0)
  hhamp5:k = table:k((hitruevowel * 25 + hitruereg * 5) + 5, fnamp, 0, 0, 0)
  hhbw1:k = table:k((hitruevowel * 25 + hitruereg * 5) + 1, fnamp, 0, 0, 0)
  hhbw2:k = table:k((hitruevowel * 25 + hitruereg * 5) + 2, fnamp, 0, 0, 0)
  hhbw3:k = table:k((hitruevowel * 25 + hitruereg * 5) + 3, fnamp, 0, 0, 0)
  hhbw4:k = table:k((hitruevowel * 25 + hitruereg * 5) + 4, fnamp, 0, 0, 0)
  hhbw5:k = table:k((hitruevowel * 25 + hitruereg * 5) + 5, fnamp, 0, 0, 0)

  // Add the retrieved values with proper weight (use the fractional
  // register and vowel numbers for that)
  // final_value = (start_value + fractional_weight * (end_value - start_value)
  // first weight values in the low register, then in the high register
  // and then between the low and high register.
  lvowel1:k = (llvowel1 + fracvowel * (lhvowel1 - llvowel1))
  hvowel1:k = (hlvowel1 + fracvowel * (hhvowel1 - hlvowel1))
  vowel1:k = (lvowel1 + fractruereg * (hvowel1 - lvowel1))
  lvowel2:k = (llvowel2 + fracvowel * (lhvowel2 - llvowel2))
  hvowel2:k = (hlvowel2 + fracvowel * (hhvowel2 - hlvowel2))
  vowel2:k = (lvowel2 + fractruereg * (hvowel2 - lvowel2))
  lvowel3:k = (llvowel3 + fracvowel * (lhvowel3 - llvowel3))
  hvowel3:k = (hlvowel3 + fracvowel * (hhvowel3 - hlvowel3))
  vowel3:k = (lvowel3 + fractruereg * (hvowel3 - lvowel3))
  lvowel4:k = (llvowel4 + fracvowel * (lhvowel4 - llvowel4))
  hvowel4:k = (hlvowel4 + fracvowel * (hhvowel4 - hlvowel4))
  vowel4:k = (lvowel4 + fractruereg * (hvowel4 - lvowel4))
  lvowel5:k = (llvowel5 + fracvowel * (lhvowel5 - llvowel5))
  hvowel5:k = (hlvowel5 + fracvowel * (hhvowel5 - hlvowel5))
  vowel5:k = (lvowel5 + fractruereg * (hvowel5 - lvowel5))

  lamp1:k = (llamp1 + fracvowel * (lhamp1 - llamp1))
  hamp1:k = (hlamp1 + fracvowel * (hhamp1 - hlamp1))
  amp1:k = (lamp1 + fractruereg * (hamp1 - lamp1))
  lamp2:k = (llamp2 + fracvowel * (lhamp2 - llamp2))
  hamp2:k = (hlamp2 + fracvowel * (hhamp2 - hlamp2))
  amp2:k = (lamp2 + fractruereg * (hamp2 - lamp2))
  lamp3:k = (llamp3 + fracvowel * (lhamp3 - llamp3))
  hamp3:k = (hlamp3 + fracvowel * (hhamp3 - hlamp3))
  amp3:k = (lamp3 + fractruereg * (hamp3 - lamp3))
  lamp4:k = (llamp4 + fracvowel * (lhamp4 - llamp4))
  hamp4:k = (hlamp4 + fracvowel * (hhamp4 - hlamp4))
  amp4:k = (lamp4 + fractruereg * (hamp4 - lamp4))
  lamp5:k = (llamp5 + fracvowel * (lhamp5 - llamp5))
  hamp5:k = (hlamp5 + fracvowel * (hhamp5 - hlamp5))
  amp5:k = (lamp5 + fractruereg * (hamp5 - lamp5))

  lbw1:k = (llbw1 + fracvowel * (lhbw1 - llbw1))
  hbw1:k = (hlbw1 + fracvowel * (hhbw1 - hlbw1))
  bw1:k = (lbw1 + fractruereg * (hbw1 - lbw1))
  lbw2:k = (llbw2 + fracvowel * (lhbw2 - llbw2))
  hbw2:k = (hlbw2 + fracvowel * (hhbw2 - hlbw2))
  bw2:k = (lbw2 + fractruereg * (hbw2 - lbw2))
  lbw3:k = (llbw3 + fracvowel * (lhbw3 - llbw3))
  hbw3:k = (hlbw3 + fracvowel * (hhbw3 - hlbw3))
  bw3:k = (lbw3 + fractruereg * (hbw3 - lbw3))
  lbw4:k = (llbw4 + fracvowel * (lhbw4 - llbw4))
  hbw4:k = (hlbw4 + fracvowel * (hhbw4 - hlbw4))
  bw4:k = (lbw4 + fractruereg * (hbw4 - lbw4))
  lbw5:k = (llbw5 + fracvowel * (lhbw5 - llbw5))
  hbw5:k = (hlbw5 + fracvowel * (hhbw5 - hlbw5))
  bw5:k = (lbw5 + fractruereg * (hbw5 - lbw5))

  // Apply the filters
  a1:a = butbp(ain * db(amp1), vowel1, bw1)
  a2:a = butbp(ain * db(amp2), vowel2, bw2)
  a3:a = butbp(ain * db(amp3), vowel3, bw3)
  a4:a = butbp(ain * db(amp4), vowel4, bw4)
  a5:a = butbp(ain * db(amp5), vowel5, bw5)

  // Create the audio output of the filter
  aout:a = ain * (1 - resonance) + resonance * (a1 + a2 + a3 + a4 + a5)
  goto Output
  else
  aout = ain
  goto Output
  endif

Output:
  xout aout
endop

instr 1
  kpitch:k = cpsmidinn(p4)                             // pitch of this note (m_formant works with MIDI notes)
  imode:i = 0                                          // Mode of VCO2 (sawtooth)
  avco:a = vco2(1, kpitch, imode, 0.5)

  // Set up parameters for the formant filter
  keytrack:k init 1                                    // 100% keytracking of formants
  resonance:k init 1                                   // Resonance/mix of the filter at full
  register:k init p5
  kvowel:k = linseg:k(2, 0.1, 1, 0.2, 2, p3 - 0.3, 2)  // Say i-e-i (yay)
  freq:i = 1
  amp:i = 2
  ibw:i = 3
  track:i = 4
  ivowel:i = 5
  form:a = m_formant(p4, keytrack, avco, resonance, register, kvowel, freq, amp, ibw, track, ivowel)
  outs form, form
endin
</CsInstruments>
<CsScore>
i 1 0 2 36 2
i 1 + . 39 2
i 1 . . 43 2
i 1 . . 48 3
i 1 . . 51 3
i 1 . . 55 3
i 1 . . 59 4
i 1 . . 60 4
e
</CsScore>
</CsoundSynthesizer>
