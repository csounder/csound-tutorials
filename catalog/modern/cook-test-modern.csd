<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-test-modern.csd: Test Tone
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 257, 7, 1, 128, 1, 0, -1, 128, -1)  // Square

instr 1                     // Test Tone Generator

  levl1:i = ampdb(90 + p4)  // Level start (dB: 0dB=Peak)
  levl2:i = ampdb(90 + p5)  // Level end (dB: 0dB=Peak)
  freq1:i = p6              // Frequency sweep start
  freq2:i = p7              // Frequency sweep end
  imode:i = p8              // Sweep mode: 0=Exp 1=Lin
  wave:i = p9               // Waveform

  levl:a = line:a(levl1, p3, levl2)
  aexp:a = expon:a(freq1, p3, freq2)
  lin:a = line:a(freq1, p3, freq2)
  sweep:a = (imode > 0 ? lin : aexp)
  osc:a = oscil3:a(levl, sweep, wave)
  outall osc / 32768

endin
</CsInstruments>
<CsScore>
// Level: 0dB=Maximum
// Mode: 0=Exp 1=Lin

//  Strt Leng Levl1 Levl2 Freq1 Freq2 Mode Wave
i 1 0.00 1.50 0     -90   440   440   0    1
e
</CsScore>
</CsoundSynthesizer>
