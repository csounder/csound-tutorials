<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1512-modern.csd: A Mongolian Singer Turns to Water
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(1, 0, 65536, 10, 1)  // sine
Sigmoid@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

// three slow random signals make a pitch as unsteady as a player's
opcode jitter(depth:i, rate1:i, rate2:i, rate3:i):(k)
  xout(randi:k(depth, rate1, .8135) + randi:k(depth, rate2, .3111) + randi:k(depth, rate3, .6711))
endop

// one formant of the voice: its share of the level, its pitch, its formant, and how far it drifts away
opcode formant(share:k, fund:k, drift:i, freq:k, octaves:k, band:i, total:i):(a)
  away:k = linseg(1, p3 * 0.3, 1, p3 * 0.7, drift)
  out:a = fof(share, fund * away, freq, octaves, band, 0.003, 0.02, 0.007, 50, Sine, Sigmoid, total, 0, 1)
  xout(out)
endop

instr 1512                                 // sygyt singing that evaporates
  // the levels, and the formants, of the two whistled harmonics
  l2:k = linseg(7.8, p3*0.05, 7.8, p3*0.05, 12.4, p3*0.2, 12.4, p3*0.05, 7.8, p3*0.05, 7.8, p3*0.1, 12.4, p3*0.4, 12.4)
  l3:k = linseg(21.9, p3*0.05, 21.9, p3*0.05, 16.9, p3*0.2, 16.9, p3*0.05, 21.9, p3*0.05, 21.9, p3*0.1, 16.9, p3*0.4, 16.9)
  sing2:k = linseg(953, p3*0.05, 953, p3*0.05, 1252, p3*0.2, 1252, p3*0.05, 953, p3*0.05, 953, p3*0.1, 1252, p3*0.4, 1252)
  sing3:k = linseg(2552, p3*0.05, 2552, p3*0.05, 2495, p3*0.2, 2495, p3*0.05, 2552, p3*0.05, 2552, p3*0.1, 2495, p3*0.4, 2495)

  // normalize: the five levels always add up to the same amplitude
  norm:k = 0.87 / (12 + l2 + l3 + 26.9 + 45.1)

  fund:k = p4 + jitter(0.01, 1/.05, 1/.111, 1/1.219) * p4
  total:i = p3 - 3                             // leave 3 seconds for the reverb
  oct:k = linseg(0, total * 0.5, 0, total * 0.2, 6, total * 0.3, 8)

  voice:a = formant(12 * norm, fund, 1.1, 317, oct, 80, total) +
            formant(l2 * norm, fund, 1.2, sing2, oct, 90, total) +
            formant(l3 * norm, fund, 1.3, sing3, oct, 120, total) +
            formant(26.9 * norm, fund, 1.4, 3417, oct, 130, total) +
            formant(45.1 * norm, fund, 1.5, 5861, oct, 140, total)
  outall(voice + (nreverb(voice, 10, 0) + nreverb(voice, 7, 1)) * 0.03)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1512  0     20   108
</CsScore>
</CsoundSynthesizer>
