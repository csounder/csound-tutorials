<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-thruzero-modern.csd: Through-Zero Flanger
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 9, .5, 1, 0)  // 1/2 Sine

instr 1                               // Stereo 'Through Zero' Flanger

  levl:i = p4 * 0.72                  // Output level
  depth:i = p5 / 1000                 // LFO depth in ms
  idelay:i = p6 / 1000                // Delay before sweep in ms
  sweep:i = p7 / 1000 - idelay        // Sweep length in ms
  imin:i = 1 / kr                     // Minimum delay

  a1:a = soundin("dl_break1.aif")
  a2:a = a1

  kfade:k = oscil1(idelay, 1, sweep, 1) // Generate sweep after delay
  afade:a = upsamp(kfade)             // Convert to sr
  lfo1:a = (1 - afade) * depth        // Invert and scale sweep
  temp:a delayr 2 * depth + 0.002
  del1:a = deltapi(imin)              // Delay L input 1 sample
  del2:a = deltapi(lfo1 + imin)       // Create moving delay tap
  delayw a1                           // Write L input to delay
  temp delayr 2 * depth + 0.002
  del3:a = deltapi(imin)              // Delay R input 1 sample
  del4:a = deltapi(lfo1 + imin)       // Create moving delay tap
  delayw a2                           // Write L input to delay
  outs1 (del1 + del2 * afade) * levl  // Level, sum L signals and output
  outs2 (del3 + del4 * afade) * levl  // Level, sum R signals and output

endin
</CsInstruments>
<CsScore>
// Depth in ms
// Delay=Sweep Delay in ms
// Time=Sweep Time in ms

//  Strt Leng Levl Depth Delay Time
i 1 0.00 1.47 0.80 5.00  0.00  2940
e
</CsScore>
</CsoundSynthesizer>
