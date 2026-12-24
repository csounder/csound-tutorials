<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-hyper-flanger-modern.csd: Hyperflanger
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -5, 100, 8192, 7500)  // Exponential convertor
Tab2@global:i = ftgen(2, 0, 8193, 10, 1)  // Sine
Tab3@global:i = ftgen(3, 0, 8193, 7, -1, 4096, 1, 4096, -1)  // Triangle
Tab4@global:i = ftgen(4, 0, 8193, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, .1)  // Fast and slow sines
Tab5@global:i = ftgen(5, 0, 33, 21, 1)  // Random

instr 1                                        // 'Hyperflanger': 4 flangers in series with staggered delays

  levl:i = p4 * 0.09                           // Output level
  dely:i = p5                                  // Manual delay (0 to 1)
  dpth:i = p6 / 2                              // LFO depth (0 to 1)
  rate:i = p7                                  // LFO rate (Hz)
  wave:i = p8                                  // LFO waveform

  ain:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input

  alfo:a = oscili:a(dpth, rate, wave)          // Generate LFO
  alfo = alfo + dpth                           // Make single ended
  alfo = tablei:a(alfo + dely, 1, 1)           // Convert to exponential
  alfo = 1 / alfo                              // Convert to delay time
  flng1:a = flanger(ain, alfo, 0, 1)           // Delay 1
  flng1 = flng1 + ain                          // Sum with input
  flng2:a = flanger(flng1, alfo * 1.25, 0, 1)  // Delay 2
  flng2 = flng2 + flng1                        // Sum with input
  flng3:a = flanger(flng2, alfo * 1.50, 0, 1)  // Delay 3
  flng3 = flng3 + flng2                        // Sum with input
  flng4:a = flanger(flng3, alfo * 1.75, 0, 1)  // Delay 4
  flng4 = flng4 + flng3                        // Sum with input
  outall (flng4 * levl) * 0.78                 // Level and output
endin
</CsInstruments>
<CsScore>
// Delay and Depth: 0 to 1
//  Strt Leng Levl Delay Depth Rate Wave
i 1 0.00 8.50 1.00 0.25  0.50  0.67 03
i 1 9.00 .    .    0.00  1.00  1.00 05
</CsScore>
</CsoundSynthesizer>
