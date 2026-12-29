<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-smooth-modern.csd: Smooth: It Finds What Hurts
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Smooth: It Finds What Hurts
// made for this library by Dr.B & Dr.C, December 2026
// Each bin is compared with its neighbors. Whatever sticks out is a resonance, a whistle or a harsh vowel,
// and only this bin is turned down, only as long as it sticks out.

gSize@global:i = 1024              // the window: 513 bins, 43 Hz wide
gBins@global:i = gSize / 2 + 1
gLate@global:i = gSize + 0         // how late the spectrum comes back, in samples

gAmp@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gMean@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gSum@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gGain@global:i = ftgen(0, 0, gSize + 1, -2, 0)

opcode Smooth(iin:i, iout:i, isum:i, bins:i):void // each bin becomes the mean of its neighbors, a third of an octave wide
  kn:k = 0
  ksum:k = 0
  while kn < bins do
  tablew ksum, kn, isum
  ksum += table:k(kn, iin)
  kn += 1
  od
  tablew ksum, bins, isum
  kn = 0
  while kn < bins do
  klo:k = max(0, int(kn * 0.8) - 2)
  khi:k = min(bins, int(kn * 1.25) + 3)
  tablew (table:k(khi, isum) - table:k(klo, isum)) / (khi - klo), kn, iout
  kn += 1
  od
endop

instr 1
  depth:k init 0.7                 // Depth, 0 to 1
  sens:k init 3                    // It may stick out by, in decibels, 0 to 15
  klo:k init 700                   // Where it works: From, 40 to 5000
  khi:k init 12000                 // Where it works: To, 1000 to 18000
  att:k init 5                     // Times: Attack, 1 to 100
  rel:k init 80                    // Times: Release, 10 to 800
  only:k init 0                    // Hear only what it takes away, 0 to 1
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  fmid:f = pvsanal((aL + aR) * 0.5, gSize, gSize / 4, gSize, 1)
  fL:f = pvsanal(aL, gSize, gSize / 4, gSize, 1)
  fR:f = pvsanal(aR, gSize, gSize / 4, gSize, 1)
  new:k = pvsftw(fmid, gAmp)
  if new == 1 then
  Smooth gAmp, gMean, gSum, gBins  // the general shape, without its peaks
  ka:k = 1 - exp(-gSize * 250 / sr / att)
  kb:k = 1 - exp(-gSize * 250 / sr / rel)
  free:k = ampdb(sens)
  kn:k = 0
  while kn < gBins do
  amp:k = table:k(kn, gAmp)
  kline:k = table:k(kn, gMean) * free + 0.0000001
  khz:k = kn * sr / gSize
  want:k = (amp > kline && khz >= klo && khz <= khi ? pow(kline / amp, depth * 1.5) : 1)
  was:k = table:k(kn, gGain)
  tablew was + (want - was) * (want < was ? ka : kb), kn, gGain
  kn += 1
  od
  endif
  fL2:f = pvsmaska(fL, gGain, 1)
  fR2:f = pvsmaska(fR, gGain, 1)
  aoL:a = pvsynth(fL2)
  aoR:a = pvsynth(fR2)
  afL:a = pvsynth(fL)              // the same detour without a change
  afR:a = pvsynth(fR)
  outs aoL + (afL - 2 * aoL) * only, aoR + (afR - 2 * aoR) * only
endin

instr 2                            // the same music without the effect, to compare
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
