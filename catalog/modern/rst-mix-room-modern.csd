<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-room-modern.csd: Make Room for the Voice
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Make Room for the Voice
// made for this library by Dr.B & Dr.C, December 2026
// The music listens to the lead. Where the lead is strong, the music steps back, and only there, and only then.
// Two sounds go in: the music, and the lead.

gSize@global:i = 1024              // the window: 513 bins, 43 Hz wide
gBins@global:i = gSize / 2 + 1
gLate@global:i = gSize + 0         // how late the spectrum comes back, in samples

gAmp@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gKey@global:i = ftgen(0, 0, gSize + 1, -2, 0)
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
  depth:k init 9                   // How far the music steps back, in decibels, 0 to 30
  sens:k init 0                    // How easily, in decibels, -18 to 18
  klo:k init 250                   // Where: From, 40 to 2000
  khi:k init 9000                  // Where: To, 1000 to 18000
  att:k init 15                    // Times: Attack, 1 to 200
  rel:k init 180                   // Times: Release, 20 to 1500
  klead:k init 0.5                 // Levels: The lead, 0 to 1.5
  mus:k init 0.9                   // Levels: The music, 0 to 1.5
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  key:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  fmid:f = pvsanal((aL + aR) * 0.5 * mus, gSize, gSize / 4, gSize, 1)
  fkey:f = pvsanal(key * klead, gSize, gSize / 4, gSize, 1)
  fL:f = pvsanal(aL * mus, gSize, gSize / 4, gSize, 1)
  fR:f = pvsanal(aR * mus, gSize, gSize / 4, gSize, 1)
  new:k = pvsftw(fmid, gAmp)
  kno:k = pvsftw(fkey, gKey)
  if new == 1 then
  Smooth gKey, gMean, gSum, gBins  // the shape of the voice
  ka:k = 1 - exp(-gSize * 250 / sr / att)
  kb:k = 1 - exp(-gSize * 250 / sr / rel)
  kn:k = 0
  while kn < gBins do
  kdiff:k = dbamp((table:k(kn, gMean) + 0.0000001) / (table:k(kn, gAmp) + 0.0000001)) + sens
  wish:k = limit((kdiff + 12) / 18, 0, 1) // 0: nobody is there. 1: the voice wants this place
  wish = wish * limit((dbamp(table:k(kn, gMean) + 0.0000001) + 84) / 18, 0, 1)
  khz:k = kn * sr / gSize
  want:k = (khz >= klo && khz <= khi ? ampdb(-depth * wish) : 1)
  was:k = table:k(kn, gGain)
  tablew was + (want - was) * (want < was ? ka : kb), kn, gGain
  kn += 1
  od
  endif
  fL2:f = pvsmaska(fL, gGain, 1)
  fR2:f = pvsmaska(fR, gGain, 1)
  aoL:a = pvsynth(fL2)
  aoR:a = pvsynth(fR2)
  alead:a = pvsynth(fkey)          // the lead goes the same way, so that it is not early
  outs aoL + alead, aoR + alead
endin

instr 2                            // without the effect: both are only added
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  key:a = diskin2:a("mix-lead.wav", 1, p2, 1)
  outs aL * 0.9 + key * 0.5, aR * 0.9 + key * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
