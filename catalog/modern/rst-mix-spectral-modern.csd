<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-spectral-modern.csd: Spectral Compressor: 513 Bands
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Spectral Compressor: 513 Bands
// made for this library by Dr.B & Dr.C, December 2026
// The spectrum is cut into 513 bands, and every one has its own compressor.
// Its line is not flat. It falls towards the high end, as music does.

gSize@global:i = 1024         // the window: 513 bins, 43 Hz wide
gBins@global:i = gSize / 2 + 1
gLate@global:i = gSize + 0    // how late the spectrum comes back, in samples

gAmp@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gGain@global:i = ftgen(0, 0, gSize + 1, -2, 0)

instr 1
  depth:k init 0.5            // Depth, 0 to 1
  kline:k init -38            // Line at 1000 Hz, -70 to -10
  slope:k init 4.5            // The line falls, in decibels for each octave, 0 to 9
  kup:k init 6                // Lift soft bins by no more than, 0 to 24
  att:k init 10               // Times: Attack, 1 to 200
  rel:k init 120              // Times: Release, 10 to 1500
  kout:k init 3               // Output, -12 to 18
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  fmid:f = pvsanal((aL + aR) * 0.5, gSize, gSize / 4, gSize, 1)
  fL:f = pvsanal(aL, gSize, gSize / 4, gSize, 1)
  fR:f = pvsanal(aR, gSize, gSize / 4, gSize, 1)
  new:k = pvsftw(fmid, gAmp)  // the loudness of every bin, in a table
  if new == 1 then
  frame:k = gSize * 250 / sr  // one step in milliseconds
  ka:k = 1 - exp(-frame / att)
  kb:k = 1 - exp(-frame / rel)
  kn:k = 1
  while kn < gBins do
  lev:k = dbamp(table:k(kn, gAmp) + 0.0000001)
  over:k = lev - (kline - slope * log2(kn * sr / gSize / 1000))
  if over > 0 then
  want:k = -over * depth
  else
  want = min(-over * depth, kup) * limit((lev + 110) / 30, 0, 1)
  endif
  old:k = table:k(kn, gGain)
  was:k = dbamp(max(old, 0.0001))
  was = (old == 0 ? 0 : was)
  now:k = was + (want - was) * (want < was ? ka : kb)
  tablew ampdb(now), kn, gGain
  kn += 1
  od
  endif
  fL2:f = pvsmaska(fL, gGain, 1)
  fR2:f = pvsmaska(fR, gGain, 1)
  aoL:a = pvsynth(fL2)
  aoR:a = pvsynth(fR2)
  outs tanh(aoL * ampdb(kout)), tanh(aoR * ampdb(kout))
endin

instr 2                       // the same music without the effect, to compare
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  outs aL, aR
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
