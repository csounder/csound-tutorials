<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-harm-tweak-modern.csd: Move Every Harmonic
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, -10, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab2@global:i = ftgen(2, 0, -10, -2, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0)
Tab3@global:i = ftgen(3, 0, -10, -2, 0.2, 0.2, 1, 1, 2, 2, 2, 2.1, 2.1, 2.1)
Tab10@global:i = ftgen(10, 0, -10, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Tab11@global:i = ftgen(11, 0, -10, -2, 1, 1, 1, 1, 0.96, 1, 1, 1, 1, 1)
Tab12@global:i = ftgen(12, 0, -10, -2, 1.02, 1, 1.02, 1, 1.02, 1, 1.02, 1, 1.02, 1)

opcode HarmTweak(sig:a, fund:k, ipartials:i, spread:i, fftsize:i, amptab:i, freqtab:i):a
  numbins:i = fftsize / 2 + 1

  freqin:i = ftgen(0, 0, numbins, 2, 0)
  ampin:i = ftgen(0, 0, numbins, 2, 0)
  freqout:i = ftgen(0, 0, numbins, 2, 0)
  ampout:i = ftgen(0, 0, numbins, 2, 0)

  fsig:f = pvsanal(sig, fftsize, fftsize / 4, fftsize * 2, 1)

  trig:k = pvsftw(fsig, ampin, freqin)

  // only read bins when there is a frame available (i.e. when ktrig > 0)
  if trig > 0 then
  // copy output tables to start
  tablecopy ampout, ampin
  tablecopy freqout, freqin

  // the basic strategy is, for each harmonic frequency (kcurpartial * kfund),
  // look through all the frequency bins to find bins which fall within the
  // range given by (kcurpartial * kfund) +- ispread.

  curpartial:k = 1
  while curpartial <= ipartials && fund * curpartial + spread < sr / 2 && fund > 20 do

  // establish upper and lower frequency boundaries, then use those values to find matching bins
  low:k = fund * curpartial - spread
  if low < 20 then
  low = 20
  endif
  high:k = fund * curpartial + spread                   // no upper boundary check because that should be handled
  // by the "while" condition

  ampscale:k = table:k(curpartial - 1, amptab)
  freqscale:k = table:k(curpartial - 1, freqtab)

  bin:k = 0
  while bin < numbins do
  curamp:k = table:k(bin, ampin)
  curfreq:k = table:k(bin, freqin)

  if curfreq > low && curfreq < high then
  newamp:k = curamp * ampscale
  newfreq:k = curfreq * freqscale
  tabw newamp, bin, ampout
  tabw newfreq, bin, freqout
  endif

  bin = bin + 1
  od                                                    // while kbin < inumbins

  curpartial = curpartial + 1
  od                                                    // while kcurpartial < ipartials &&...

  // write table values back to pv stream
  pvsftr fsig, ampout, freqout
  endif                                                 // if ktrig > 0

  aout:a = pvsynth(fsig)

  xout aout
endop

instr 1
  ain:a = diskin2:a("Viola.arco.ff.sulC.Db3.mono.wav")  // source: University of Iowa Musical Instrument Samples project

  ipartials:i = p4
  spread:i = p5
  amptab:i = p6
  freqtab:i = p7

  fund:k, amp:k ptrack ain, 1024

  aout:a = HarmTweak(ain, fund, ipartials, spread, 1024, amptab, freqtab)

  outs aout * 0.87, aout * 0.87

endin

instr 2
  // instrument 2 performs a "harmonic glissando", with even harmonics starting sharp and sliding downward to their natural state; odd harmonics start flat and slide upward.

  ain:a = diskin2:a("Viola.arco.ff.sulC.Db3.mono.wav")  // source: University of Iowa Musical Instrument Samples project

  bend:i = p4                                           // glissando range, from 1-ibend to 1+ibend

  ipartials:i = 10
  spread:i = 20
  amptab:i = ftgen(0, 0, -10, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
  freqtab:i = ftgen(0, 0, -10, -2, 0)                   // start with an empty table

  fund:k, amp:k ptrack ain, 1024

  rise:k = linseg:k(1 - bend, p3 * 0.75, 1)
  fall:k = linseg:k(1 + bend, p3 * 0.75, 1)

  // even harmonics (using odd indices because the table indices start from 0)
  tabw fall, 1, freqtab
  tabw fall, 3, freqtab
  tabw fall, 5, freqtab
  tabw fall, 7, freqtab
  tabw fall, 9, freqtab

  // odd harmonics
  tabw rise, 0, freqtab
  tabw rise, 2, freqtab
  tabw rise, 4, freqtab
  tabw rise, 6, freqtab
  tabw rise, 8, freqtab

  aout:a = HarmTweak(ain, fund, ipartials, spread, 1024, amptab, freqtab)

  outs aout * 0.87, aout * 0.87

endin
</CsInstruments>
<CsScore>
// amplitude tables
//               harm# 1   2   3   4   5   6   7   8   9   10

// frequency tables
//               harm# 1   2   3   4   5   6   7   8   9   10

//        partials  spread ampft freqft
i 1 0 3 10 20 1 10  // original sound (unmodified)

i 1 3 3 10 20 2 10  // 3rd harmonic isolated

i 1 6 3 10 20 3 10  // upper harmonics boosted, first two
// harmonics attenuated

i 1 9 3 10 20 1 11  // all harmonic amplitudes normal,
// but fifth harmonic flattened

i 1 12 3 10 20 1 12  // odd harmonics sharpened

// Glissando instrument
// range
i 2 15 3 0.05  // harmonic glissando, with even harmonics starting sharp
// and odd harmonics starting flat, then converging

i 2 18 3 0.25  // a more extreme glissando

e
</CsScore>
</CsoundSynthesizer>
