<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wgpluck-modern.csd: Plucked String with Losses
// Menno Knevel. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave.

// by Menno Knevel 2021

instr 1

  cps:i = 220
  amp:i = 1
  pick:k = 0.5
  plk:i = 0
  damp:i = p4
  filt:i = p5
  choice:i = p6

  if choice == 1 then
  xcite:a = a(0)                   // no exciter signal
  else
  xcite = diskin2:a("fox.wav", 1)  // use the fox as exciter
  xcite *= 0.15                    // but lower amplitude
  endif

  apluck:a = wgpluck(cps, amp, pick, plk, damp, filt, xcite)
  apluck = dcblock2(apluck)        // gets rid of DC offset
  outs apluck, apluck

endin
</CsInstruments>
<CsScore>
s
//           damp     filter  choice
i 1 0 8 10 1000 1
i 1 + 8 30 10   1
s
i 1 0 8 10 1000 2
i 1 + 8 30 10   2
e
</CsScore>
</CsoundSynthesizer>
