<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-cz-random-resonance-modern.csd: Resonance without a Filter
// Anthony Kozar. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16385, 10, 1)
Tab2@global:i = ftgen(2, 0, 16385, -19, 1, 0.5, 270, 0.5)  // unipolar inverted cosine
Tab3@global:i = ftgen(3, 0, 16385, 9, 1, 1.0, 270)  // bipolar inverted cosine
Tab5@global:i = ftgen(5, 0, 4097, 7, 0.0, 2048, 1.0, 2049, 0.0)  // unipolar triangle
Tab6@global:i = ftgen(6, 0, 4097, 7, 1.0, 2048, 1.0, 2049, 0.0)  // "trapezoid"

instr 3
  freq:i = cpspch(p4)
  loReson:i = p5                             // scalar for lowest amount of resonance
  hiReson:i = p6                             // scalar for highest amount of resonance
  itable:i = p7
  smoothtbl:i = p8
  maxamp:i = 0.854
  nosync:a init 0.0

  // calculate the range of random "resonance" frequencies
  low:i = freq * loReson
  high:i = freq * hiReson
  range:i = high - low

  // generate a new random freq between ilow and ihigh
  arnd:a = linrand:a(range)
  rndfreq:a = arnd + low

  // pair of synced phasors
  slavecps:a init freq
  master:a, async:a syncphasor freq, nosync  // master
  slave:a, sync2:a syncphasor slavecps, async // slave

  // check if at beginning of master cycle
  // and if so, assign a new random freq to slave phasor
  ksync:k init 0
  ksync = vaget(0, async)

  if (ksync == 1.0) then
  slavecps = rndfreq
  endif

  // generate sound
  osc:a = tablei:a(slave, itable, 1)         // use slave phasor to read a (co)sine table
  smooth:a = tablei:a(master, smoothtbl, 1)  // use master phasor to read smoothing table
  aout:a = osc * smooth
  declick:a = linseg:a(0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0)

  outall aout * declick * maxamp
endin

// adds low and high "resonance" values for the end of the note
// with a lines from start to the end values
instr 4
  dur:i = p3
  freq:i = cpspch(p4)
  loResSt:i = p5                             // start value for lowest amount of resonance
  hiResSt:i = p6                             // start value for highest amount of resonance
  loResEnd:i = p7                            // end value for lowest amount of resonance
  hiResEnd:i = p8                            // end value for highest amount of resonance
  itable:i = p9
  smoothtbl:i = p10
  maxamp:i = 0.854
  nosync:a init 0.0

  // calculate the range of random "resonance" frequencies
  lostart:i = freq * loResSt
  histart:i = freq * hiResSt
  loend:i = freq * loResEnd
  hiend:i = freq * hiResEnd

  // generate a new random freq between klow and khigh
  low:k = line:k(lostart, dur, loend)
  high:k = line:k(histart, dur, hiend)
  range:k = high - low
  arnd:a = linrand:a(range)
  rndfreq:a = arnd + low

  // pair of synced phasors
  slavecps:a init freq
  master:a, async:a syncphasor freq, nosync  // master
  slave:a, sync2:a syncphasor slavecps, async // slave

  // check if at beginning of master cycle
  // and if so, assign a new random freq to slave phasor
  ksync:k init 0
  ksync = vaget(0, async)

  if (ksync == 1.0) then
  slavecps = rndfreq
  endif

  // generate sound
  osc:a = tablei:a(slave, itable, 1)         // use slave phasor to read a (co)sine table
  smooth:a = tablei:a(master, smoothtbl, 1)  // use master phasor to read smoothing table
  aout:a = osc * smooth
  declick:a = linseg:a(0.0, 0.05, 1.0, p3 - 0.1, 1.0, 0.05, 0.0)

  outall aout * declick * maxamp
endin
</CsInstruments>
<CsScore>
// Cosine resonance with a sine table
i 3 0 5 7.00 0.5 16.0 1 2
i . + . 8.00 1.0 4.0
i . + . 9.00 2.0 10.0

i 4 15 5 8.07 0.2 10.0 1.0 1.0 1 2

e
</CsScore>
</CsoundSynthesizer>
