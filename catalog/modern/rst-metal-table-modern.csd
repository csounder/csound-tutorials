<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-metal-table-modern.csd: A Waveform that Trembles
// Rory Walsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// no need to build this entire table, "gifTriMet ftgen 7, 0, 65, 2, 0" would ahve done,
// but I wanted to test it against the table I fill in my UDO
gfTriMet@global:i = ftgen(7, 0, 65, 2, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -11, -12, -13, -14, -15, -16, -15, -14, -13, -12, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1)

// replicates your ftgenonce call..
opcode JitterTable(TriJittAmp:k, TriJittMin:k, TriJittMax:k):void
  kCount:k = 0
  while kCount < 16 do         // scaling by 1/20 to ensure it doesn't go above below 1/-1, and leave roomfor added jitter...
  JitValue:k = jitter(TriJittAmp, TriJittMin, TriJittMax)
  tabw JitValue + kCount * (1 / 20), kCount, gfTriMet
  kCount += 1
  od
  while kCount < 33 do
  JitValue = jitter(TriJittAmp, TriJittMin, TriJittMax)
  tabw JitValue + (32 - kCount) * (1 / 20), kCount, gfTriMet
  kCount += 1
  od
  while kCount < 48 do
  JitValue = jitter(TriJittAmp, TriJittMin, TriJittMax)
  tabw JitValue + (32 - kCount) * (1 / 20), kCount, gfTriMet
  kCount += 1
  od
  while kCount < 64 do
  JitValue = jitter(TriJittAmp, TriJittMin, TriJittMax)
  tabw JitValue + (kCount - 64) * (1 / 20), kCount, gfTriMet
  kCount += 1
  od
endop

// trigger by the keyboard
instr 1
  amp:i = p4
  cps:i = p5

  TriJittAmp:k init 0.0001     // Jitter amplitude slider, 0.001 to 0.05
  TriPreMirrAmp:k init 1.0000  // Pre mirror amplitude slider, 1 to 13.5
  TriJittMin:k init 0.01
  TriJittMax:k init 19.9

  JitterTable TriJittAmp, TriJittMin, TriJittMax

  osc:a = oscili:a(TriPreMirrAmp, cps, 7)
  mirr:a = mirror:a(osc, -1, 1)
  mix:a = mirr * amp
  outs mix * 0.0035, mix * 0.0035

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
