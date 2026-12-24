<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-harm-env-modern.csd: Turn Every Harmonic Up or Down
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, -1, -2, 1)
Tab2@global:i = ftgen(2, 0, -10, -2, 8, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5)
Tab3@global:i = ftgen(3, 0, -10, -2, 0.2, 0.2, 0.2, 0.2, 1.5, 1.5, 1.5, 1.5, 2.0, 2.5)
Tab4@global:i = ftgen(4, 0, -10, -2, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0)
Tab5@global:i = ftgen(5, 0, -10, -2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0)
Tab6@global:i = ftgen(6, 0, -10, -2, 0, 0, 2, 0, 2, 0, 2, 0, 2, 0)
Tab7@global:i = ftgen(7, 0, -10, -2, 0, 0, 0, 0, 0, 0.9, 9.6, 0, 0, 0)

opcode ApplyHarmEnv(fund:k, ipartials:i, spread:i, numbins:i, harmtab:i, ampin:i, freqin:i, ampout:i, freqout:i):void
  // NOTE: ApplyHarmEnv does not actually change frequency bins, so ifreqout could arguably
  // be left out entirely. However, I'm leaving it in for symmetry, and in case I want to allow
  // frequency modifications in the future.

  // copy output tables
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

  kscale:k = table:k(curpartial - 1, harmtab)

  bin:k = 0
  while bin < numbins do
  curfreq:k = table:k(bin, freqin)
  curamp:k = table:k(bin, ampin)

  if curfreq > low && curfreq < high then
  newamp:k = curamp * kscale
  tabw newamp, bin, ampout
  endif

  bin = bin + 1
  od                                                    // while kbin < inumbins

  curpartial = curpartial + 1
  od                                                    // while kcurpartial < ipartials &&...

endop

opcode HarmEnv(ain:a, fund:k, ipartials:i, spread:i, fftsize:i, harmtab:i):a
  // wrapper for ApplyHarmEnv to handle the table allocation and other stuff
  numbins:i = fftsize / 2 + 1

  freqin:i = ftgen(0, 0, numbins, 2, 0)
  ampin:i = ftgen(0, 0, numbins, 2, 0)
  freqout:i = ftgen(0, 0, numbins, 2, 0)
  ampout:i = ftgen(0, 0, numbins, 2, 0)

  fsig:f = pvsanal(ain, fftsize, fftsize / 4, fftsize * 2, 1)

  trig:k = pvsftw(fsig, ampin, freqin)

  // only write bins when there is a frame available (i.e. when ktrig > 0)
  if trig > 0 then
  ApplyHarmEnv fund, ipartials, spread, numbins, harmtab, ampin, freqin, ampout, freqout

  pvsftr fsig, ampout, freqout
  endif

  aout:a = pvsynth(fsig)

  xout aout
endop

instr 1
  ain:a = diskin2:a("Viola.arco.ff.sulC.Db3.mono.wav")  // source: University of Iowa Musical Instrument Samples project

  ipartials:i = p4
  spread:i = p5
  harmtab:i = p6

  fund:k, amp:k ptrack ain, 1024

  aout:a = HarmEnv(ain, fund, ipartials, spread, 1024, harmtab)

  outs aout, aout

endin
</CsInstruments>
<CsScore>
//               harm# 1   2   3   4   5   6   7   8   9   10

//        partials   spread  table
i 1 0 3.5 1  15 1  // original sound (unmodified)
i 1 + 3.5 10 15 2  // fundamental boosted, other harmonics
// suppressed
i 1 + 3.5 10 15 3  // brightening higher harmonics
i 1 + 3.5 10 15 4  // third harmonic only
i 1 + 3.5 10 15 5  // fourth harmonic only
i 1 + 3.5 10 15 6  // odd harmonics only, no fundamental
i 1 + 3.5 10 15 7  // 6th-7th harmonics only,
// with volumes roughly equalized

e
</CsScore>
</CsoundSynthesizer>
