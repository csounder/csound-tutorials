<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2902-modern.csd: Analog Synthesizer with Pulse and Sawtooth Oscillators
// Michael A. Pocino. From The Csound Book, chapter 29. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 1024, 10, 1)  // sine wave for the LFO
Saw@global:i        = ftgen(3, 0, 1024, 7, -1, 1024, 1)  // sawtooth waveform
Comparator@global:i = ftgen(4, 0, 1024, 7, -1, 512, -1, 0, 1, 512, 1)  // comparator

opcode compare(x:a, ref:a):(a)                 // the comparator: 1 when x is above ref, -1 when it is below
  xout(table:a(x - ref, Comparator, 1, 0.5))
endop

instr 2902                                   // analog synth with pulse and sawtooth oscillators
  saw:a = oscili(1, p5, Saw)
  width:k = oscil:k(0.1, 2.3, Sine) + 0.2
  pulse:a = compare(saw / 2, a(-width))
  env:k = linseg(0, 0.2 * p3, 1, 0.1 * p3, 0.8, 0.5 * p3, 0.8, 0.2 * p3, 0)
  cutoff:k = 800 + p5 * 0.1 + 200 * env      // follows the pitch and the envelope
  outall(p4 * env * butterlp(0.5 * saw + 0.5 * pulse, cutoff))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   freq
i 2902  0     6    0.18  110
i 2902  0     6    0.18  165
i 2902  1     5    0.18  55
i 2902  1     5    0.12  440
i 2902  1     5    0.12  220
i 2902  1     5    0.12  660
i 2902  1     5    0.12  330
i 2902  6     6    0.18  87
i 2902  6     6    0.18  131
i 2902  6     6    0.18  44
i 2902  6     6    0.12  349
i 2902  6     6    0.12  523
i 2902  6     3    0.12  262
i 2902  9     3    0.12  294
i 2902  12    3    0.12  330
i 2902  12    6    0.18  110
i 2902  12    6    0.18  165
i 2902  12    6    0.18  55
i 2902  12    6    0.12  440
i 2902  12    6    0.12  220
i 2902  12    6    0.12  660
</CsScore>
</CsoundSynthesizer>
