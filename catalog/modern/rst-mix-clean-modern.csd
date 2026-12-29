<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-clean-modern.csd: Clean First
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Clean First
// made for this library by Dr.B & Dr.C, December 2026
// The first worker in the row. It takes away what is not music: a constant offset, the rumble below everything,
// the hum of the mains, and then the hiss, which it learns by itself in the pauses.

gSize@global:i = 1024    // the window: 513 bins, 43 Hz wide
gBins@global:i = gSize / 2 + 1
gLate@global:i = gSize + 0 // how late the spectrum comes back, in samples

gAmp@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gFloor@global:i = ftgen(0, 0, gSize + 1, -2, 0)
gGain@global:i = ftgen(0, 0, gSize + 1, -2, 0)

instr 1
  depth:k init 18        // Take the noise down by, in decibels, 0 to 40
  sens:k init 9          // Noise is what is less than this above the floor, in decibels, 0 to 24
  rumble:k init 45       // Rumble: Cut below, 10 to 200
  hum:k init 60          // Hum: 50 in Europe and 60 in America, 0 is off, 0 to 60
  rel:k init 80          // Times: Release, 20 to 500
  only:k init 0          // Hear only what it takes away, 0 to 1
  a0:a = diskin2:a("mix-dirty.wav", 1, p2, 1)
  ain:a = dcblock2(a0)   // 1. the offset, before anybody measures anything
  ain = butterhp(ain, rumble) // 2. the rumble
  if hum > 20 then       // 3. the hum, and its third harmonic
  ain = areson(ain, hum, 4, 1)
  ain = areson(ain, hum * 3, 5, 1)
  endif
  fsig:f = pvsanal(ain, gSize, gSize / 4, gSize, 1)
  new:k = pvsftw(fsig, gAmp)
  if new == 1 then       // the hiss, bin by bin
  kb:k = 1 - exp(-gSize * 250 / sr / rel)
  free:k = ampdb(sens)
  kn:k = 0
  while kn < gBins do
  amp:k = table:k(kn, gAmp)
  kfl:k = table:k(kn, gFloor)
  if kfl == 0 then
  kfl = amp
  elseif amp < kfl then  // the floor falls quickly ...
  kfl = kfl + (amp - kfl) * 0.1
  else
  kfl = kfl * 1.003      // ... and rises very slowly
  endif
  tablew kfl, kn, gFloor
  want:k = (amp < kfl * free ? ampdb(-depth) : 1)
  was:k = table:k(kn, gGain)
  tablew was + (want - was) * (want > was ? 0.7 : kb), kn, gGain
  kn += 1
  od
  endif
  fgate:f = pvsmaska(fsig, gGain, 1)
  aout:a = pvsynth(fgate)
  same:a = pvsynth(fsig)
  aout = aout + (same - 2 * aout) * only
  outs aout, aout
endin

instr 2                  // the recording as it came
  ain:a = diskin2:a("mix-dirty.wav", 1, p2, 1)
  outs ain, ain
endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
