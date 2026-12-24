<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm2-modern.csd: FM with Other Waves
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 10, 10, 8, 0, 6, 0, 4, 0, 1)
Tab3@global:i = ftgen(3, 0, 1024, 10, 10, 0, 5, 5, 0, 4, 3, 0, 1)
Tab4@global:i = ftgen(4, 0, 1024, 10, 10, 0, 9, 0, 0, 8, 0, 7, 0, 4, 0, 2, 0, 1, 0)

// A Simple FM Instrument
// with swept modulation index
// Non Sinusoidal Waveforms

instr 1
  car:i = 1
  mod:i = 1
  freq:i = 55                                    // function f1 (sine wave: 2k)
  iamp:i = ampdb(86)                             // function f2
  kamp:k = linseg:k(0, p3 * 0.1, iamp, p3 * 0.8, iamp, p3 * 0.1, 0) // function f3
  ind:k = line:k(p5, p3, p6)                     // function f4
  a1:a = foscili(kamp, freq, car, mod, ind, p4)  // p4=alternate waveform
  outall a1 / 32768                              // p5=swept modulation index begin
endin                                            // p6=swept modulation index peak
</CsInstruments>
<CsScore>
// Testing Modulation Index and C:M Ratios

//     Start    Dur      Func   Start   End
//     in Sec   in Sec   Table  Index   Index

i 1 0  5 1 40  0
i 1 10 . 2 80  0
i 1 20 . 3 120 0
i 1 30 . 4 240 0
s
i 1 0  5 1 40  10
i 1 10 . 2 80  20
i 1 20 . 3 120 30
i 1 30 . 4 240 40
s
i 1 0 2 1 40  0
i 1 2 . 2 80  0
i 1 4 . 3 120 0
i 1 6 . 4 160 0
s
i 1 0 2 1 200 0
i 1 2 . 2 300 0
i 1 4 . 3 500 0
i 1 6 . 4 800 0
e
</CsScore>
</CsoundSynthesizer>
