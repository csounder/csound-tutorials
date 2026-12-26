<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-river-modern.csd: River Synth
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSfn@global:i = ftgen(0, 0, 262144, 10, 1) // source waveform for the fof2 burbles (a sine wave)
gAttDec@global:i = ftgen(0, 0, 262144, 16, 0, 262144, 4, 1) // envelope shape for fof2 grains

instr 1

  // river graphics
  kPhs:k = phasor:k(-rspline:k(0.3, 0.4, 0.4, 0.5))
  k1:k = rspline:k(0.4, 0.9, 2, 3)
  if metro:k(20) == 1 then
  reinit RIVER
  endif
RIVER:
  gi1@global:i = ftgen(1, 0, 512, -9, 3, i(k1), i(kPhs) * 360)

  rireturn

  kPhs = phasor:k(-rspline:k(0.2, 0.5, 0.4, 0.5))
  k1 = rspline:k(0.4, 0.9, 2, 3)
  if metro:k(20) == 1 then
  reinit RIVER2
  endif
RIVER2:
  gi2@global:i = ftgen(2, 0, 512, -9, 4, i(k1), i(kPhs) * 360)

  rireturn

  kPhs = phasor:k(-rspline:k(0.9, 1.2, 0.4, 0.5))
  k1 = rspline:k(0.2, 0.4, 2, 3)
  if metro:k(20) == 1 then
  reinit RIVER3
  endif
RIVER3:
  gi3@global:i = ftgen(3, 0, 512, -9, 2, i(k1), i(kPhs) * 360)

  rireturn

  // read in widgets
  kGulp:k init 1         // Gulp
  GulpLev:k init 3       // Level, 0 to 6
  GulpDens:k init 6      // Density, 1 to 1000
  GulpDur:k init 0.17    // Duration, 0.005 to 1
  GulpGliss:k init 0.25  // Glide, -1 to 1
  GulpPitch:k init 80    // Pitch, 20 to 10000
  GulpDiverg:k init 2    // Spread, 0 to 6
  GulpHPF:k init 300     // Low cut, 20 to 1000
  GulpAttDec:k init 0.3  // Att/dec, 0.1 to 0.9

  kRoar:k init 1         // Roar: On
  RoarLev:k init 1       // Roar: Level, 0 to 4
  RoarTone:k init 100    // Roar: Center frequency, 50 to 4000
  RoarBW:k init 5        // Roar: Bandwidth, 0.3 to 5

  Burb:k init 1          // Burble: On
  BurbLev:k init 1.2     // Burble: Level, 0 to 2
  BurbDens:k init 1400   // Burble: Density, 1 to 2000
  BurbDur:k init 0.034   // Burble: Duration, 0.001 to 0.1
  BurbGliss:k init 0.3   // Burble: Glide, -1 to 1
  BurbPitch:k init 380   // Burble: Pitch, 20 to 8000
  BurbDiverg:k init 1.5  // Burble: Spread, 0 to 10

  // gulps

  iPan:i = 0.2
  Fund:k = GulpPitch
  Diverg:k = gauss:k(GulpDiverg)
  Fund *= 2^Diverg

  dur:k = linrand:k(GulpDur)
  dur += GulpDur * 0.5

  ris:k = dur * GulpAttDec
  dec:k = dur * (1 - GulpAttDec)

  Dens:k = randomi:k(GulpDens * 0.5, GulpDens * 2, GulpDens, 1)

  Amp:k = exprand:k(GulpLev)

  Gliss:k = exprand:k(0.4 * GulpGliss)
  Gliss += 8 * GulpGliss

  band:k = 10

  aGulp:a = fof2((ampdbfs(GulpLev) - ampdbfs(Amp)) * 0.4 * kGulp, Dens, Fund, 0, band, ris, dur, dec, 2000, gSfn, gAttDec, 3600, 0, Gliss)
  aGulp = buthp(aGulp, port:k(GulpHPF, 0.05))
  aL:a, aR:a pan2 aGulp, 0.5 - iPan
  outs aL * 0.64, aR * 0.64
  Fund = GulpPitch
  Diverg = gauss:k(GulpDiverg)
  Fund *= 2^Diverg

  dur = linrand:k(GulpDur)
  dur += GulpDur * 0.5

  ris = dur * GulpAttDec
  dec = dur * (1 - GulpAttDec)

  Dens = randomi:k(GulpDens * 0.5, GulpDens * 2, GulpDens, 1)

  Amp = exprand:k(GulpLev)

  Gliss = exprand:k(0.4 * GulpGliss)
  Gliss += 8 * GulpGliss

  band = 10

  aGulp = fof2((ampdbfs(GulpLev) - ampdbfs(Amp)) * 0.4 * kGulp, Dens, Fund, 0, band, ris, dur, dec, 2000, gSfn, gAttDec, 3600, 0, Gliss)
  aGulp = buthp(aGulp, port:k(GulpHPF, 0.05))
  aL, aR pan2 aGulp, 0.5 + iPan
  outs aL * 0.64, aR * 0.64

  // roar

  aRoar:a = dust2:a(rspline(0.4, 0.6, 0.2, 0.3), rspline:k(10000, 12000, 0.2, 0.3))
  aRoar = butbp(aRoar, RoarTone, RoarTone * RoarBW)
  kCF:k = rspline:k(1200, 2000, 4, 1)
  aRoar = tone(aRoar, kCF)
  outch 1, aRoar * RoarLev * kRoar
  aRoar = dust2:a(rspline(0.4, 0.6, 0.2, 0.3), rspline:k(10000, 12000, 0.2, 0.3))
  aRoar = butbp(aRoar, RoarTone, RoarTone * RoarBW)
  kCF = rspline:k(1200, 2000, 4, 1)
  aRoar = tone(aRoar, kCF)
  outch 2, aRoar * RoarLev * kRoar

  // burble

  iPan = 0.2
  Fund = BurbPitch
  Diverg = gauss:k(BurbDiverg)
  Fund *= 2^Diverg

  dur = linrand:k(BurbDur)
  dur += BurbDur * 0.5

  ris = dur * 0.2
  dec = dur * 0.8

  Dens = randomi:k(BurbDens * 0.5, BurbDens * 2, BurbDens, 1)

  Amp = linrand:k(BurbLev)

  Gliss = exprand:k(0.4 * BurbGliss)
  Gliss += 8 * BurbGliss

  band = 10

  Burble:a = fof2((ampdbfs(BurbLev) - ampdbfs(Amp)) * 0.1 * Burb, Dens, Fund, 0, band, ris, dur, dec, 5000, gSfn, gAttDec, 3600, 0, Gliss)
  aL, aR pan2 Burble, 0.5 - iPan
  outs aL * 0.64, aR * 0.64
  Fund = BurbPitch
  Diverg = gauss:k(BurbDiverg)
  Fund *= 2^Diverg

  dur = linrand:k(BurbDur)
  dur += BurbDur * 0.5

  ris = dur * 0.2
  dec = dur * 0.8

  Dens = randomi:k(BurbDens * 0.5, BurbDens * 2, BurbDens, 1)

  Amp = linrand:k(BurbLev)

  Gliss = exprand:k(0.4 * BurbGliss)
  Gliss += 8 * BurbGliss

  band = 10

  Burble = fof2((ampdbfs(BurbLev) - ampdbfs(Amp)) * 0.1 * Burb, Dens, Fund, 0, band, ris, dur, dec, 5000, gSfn, gAttDec, 3600, 0, Gliss)
  aL, aR pan2 Burble, 0.5 + iPan
  outs aL * 0.64, aR * 0.64

endin
</CsInstruments>
<CsScore>
i 1 0 36  // play a long note...
</CsScore>
</CsoundSynthesizer>
