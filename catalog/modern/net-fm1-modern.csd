<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fm1-modern.csd: FM Test Bench
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)

// Simple FM Instrument
// with swept modulation index

instr 1
  iamp:i = ampdbfs(p4)                                    // p4 = amplitude in db
  kamp:k = linseg:k(0, p3 * 0.1, iamp, p3 * 0.8, iamp, p3 * 0.1, 0) // p5 = oscillator freq in Hz
  ind:k = linseg:k(p8, p3 * 0.7, p9, p3 * 0.3, p8)        // p6 = carrier freq ratio
  a1:a = foscili(kamp, p5, p6, p7, ind, 1)                // p7 = mod freq ratio
  outall a1                                               // p8 = start mod sweep
endin                                                     // p9 = peak mod sweep
</CsInstruments>
<CsScore>
// Testing Modulation Index and C:M Ratios
// Example Csound Note List

//     Start    Dur      Amp    Pitch Carrier  Mod    Start   Peak
//     in Sec   in Sec   in Db  in Hz Ratio    Ratio  Index   Index

i 1 0   30 -4 55 1 1 0 20
i 1 30  30 -4 55 1 1 0 40
i 1 60  30 -4 55 1 1 0 80
i 1 90  30 -4 55 1 1 0 160
i 1 120 30 -4 55 1 1 0 320
s
i 1 0   30 -4 55 1 1 0 640
i 1 30  30 -4 55 1 1 0 1280
i 1 60  30 -4 55 1 1 0 2560
i 1 90  30 -4 55 1 1 0 5120
i 1 120 30 -4 55 1 1 0 10240
e
</CsScore>
</CsoundSynthesizer>
