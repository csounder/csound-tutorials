<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-fm-modern.csd: A Delay Line That Plays FM
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 2048, 1, 4096, -1, 2048, 0)  // Tri
Tab3@global:i = ftgen(3, 0, 8193, 7, 1, 4096, 1, 0, -1, 4096, -1)  // Square
Tab4@global:i = ftgen(4, 0, 8193, 7, -1, 8192, 1)  // Ramp

instr 1                // Audio FM Of Sample.

  p3 = p3 + 0.1        // Adjust length to compensate for delay
  levl:i = p4          // Output level
  depth:i = p5 / 1000  // Convert depth to ms
  freq1:i = p6         // Start mod freq
  freq2:i = p7         // End mod freq
  wave:i = p8          // Modulation waveform
  ifm:i = p9 / 100000  // Self-modulation

  ain:a = soundin("dl_break1.aif")
  ain = ain * 32768

  sweep:k = expseg:k(freq1, p3, freq2)
  fm1:a = oscili:a(depth, sweep, wave)
  fm2:a = ain * ifm
  ax:a delayr 0.1
  aout:a = deltapi(0.05 + fm1 + fm2)
  delayw ain
  outall (aout * levl) / 32768

endin
</CsInstruments>
<CsScore>
// Max depth = 50ms

//  Strt Leng Levl Depth Freq1 Freq2 Wave Self-mod
i 1 0.00 1.00 1.00 10.0  1.00  5000  01   0.00
i 1 2.00 .    .    0.00  10.0  10.0  01   1.00
i 1 4.00 .    .    25.0  0.10  9999  04   0.00
e
</CsScore>
</CsoundSynthesizer>
