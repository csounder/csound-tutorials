<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-effect-modern.csd: Four Alarms
// Juno Chen. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab3@global:i = ftgen(3, 0, 512, -7, 1, 512, 2, 0, 1)
Tab4@global:i = ftgen(4, 0, 512, -7, 1, 128, 1, 0, 1.6818, 128, 1.6818, 0, 1, 128, 1, 0, 1.6818, 128, 1.6818, 0, 1)
Tab5@global:i = ftgen(5, 0, 512, -7, 2, 512, 1, 0, 2)
Tab6@global:i = ftgen(6, 0, 512, -7, 0, 128, 0, 0, 1, 128, 1, 0, 0, 128, 0, 0, 1, 128, 1, 0, 0)

instr 1  // siren
  // FUNC1 saw-tooth waveform
  // FUNC3 opposite saw-tooth transfer function

  amp:i = ampdbfs(p5) * 2
  a4:a = oscil:a(1, 2, 3)
  sig:a = oscil:a(amp, cpspch(p4) * a4, 1)
  outall sig
endin

instr 2  // alarm
  // FUNC2 square waveform
  // FUNC4 square transfer function

  amp:i = ampdbfs(p5) * 2
  a3:a = oscil:a(1, 8, 4)
  sig:a = oscil:a(amp, cpspch(p4) * a3, 2)
  outall sig
endin

instr 3  // altered siren
  // FUNC1 saw-tooth waveform
  // FUNC5 saw-tooth transfer function

  amp:i = ampdbfs(p5) * 2
  a2:a = oscil:a(1, 2, 5)
  sig:a = oscil:a(amp, cpspch(p4) * a2, 1)
  outall sig
endin

instr 4  // alert
  // FUNC1 saw-tooth waveform
  // FUNC6 consecutive-repeat transfer function

  amp:i = ampdbfs(p5) * 2
  a1:a = oscil:a(1, 8, 6)
  sig:a = oscil:a(amp, cpspch(p4) * a1, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1 0.5 0.3333 0.25 0.2 0.1666 0.1429 0.125 0.1111 0.1 0.0909 0.0833 0.0769 0.0714 0.0667
    0.0625 0.0588 0.0556 0.0526 0.05 0.0476 0.0455 0.0435 0.0417 0.04 0.0385 0.0370 0.0357 0.0345
    0.0333 0.0323 0.03125 0.0303 0.0294 0.0286 0.0278 0.02703 0.0263 0.02564 0.025 0.0244 0.0238
    0.0233 0.02272 0.02222 0.02174 0.0218 0.02083 0.02041 0.02 0.01961 0.01923 0.01887 0.01852
    0.01818 0.01786 0.01754 0.01724 0.01695 0.01667 0.01639 0.01613 0.0159 0.01563  // SAWTOOTH WAVE (6DB/OCT)
f 2 0 512 10 1 0 0.3333 0 0.2 0 0.1429 0 0.1111 0 0.0909 0 0.0769 0 0.0667 0 0.0588 0 0.0526 0
    0.0476 0 0.0435 0 0.04 0 0.0370 0 0.0345 0 0.0323 0 0.0303 0 0.0286 0 0.02703 0 0.02564 0 0.0244
    0 0.0233 0 0.02222 0 0.0218 0 0.02041 0 0.01961 0 0.01887 0 0.01818 0 0.01754 0 0.01695 0
    0.01639 0 0.0159 0  // SQUARE WAVE (50:50 - 50% DUTY CYCLE)

i 1 0  4 9.00 -10
i 1 28 4 9.00 -10
i 2 4  4 9.00 -10
i 2 16 4 9.00 -10
i 3 8  4 9.00 -10
i 3 20 4 9.00 -10
i 4 12 4 9.00 -10
i 4 24 4 9.00 -10
e
</CsScore>
</CsoundSynthesizer>
