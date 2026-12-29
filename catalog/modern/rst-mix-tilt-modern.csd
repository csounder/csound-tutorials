<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-mix-tilt-modern.csd: Balance: Eight Bands and a Straight Line
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Balance: Eight Bands and a Straight Line
// made for this library by Dr.B & Dr.C, December 2026
// On an analyzer, a good mix falls by about 4.5 decibels in each octave. Bands that grow wider
// with the frequency collect 3 of these again, so 1.5 remain. This equalizer measures eight bands, compares them with such a line, and moves very slowly towards it.

gFreq@global:i = ftgen(0, 0, -8, -2, 60, 120, 250, 500, 1000, 2000, 4000, 8000)

opcode Bands, aakk, aaakkkkkio   // one band: measure it, correct it, and call the next one
  aL:a, aR:a, ain:a, amount:k, slope:k, mean:k, shift:k, time:k, bands:i, num:i xin
  freq:i = table:i(num, gFreq)
  band:a = butterbp(ain, freq, freq * 0.7)
  lev:k = rms(band)
  lev = port(lev, 0.4)
  kdb:k = dbamp(lev + 0.00001)
  kline:k = mean - slope * (num - 3.5) // what this band should be
  want:k = (kdb > -70 ? limit((kline - kdb) * amount, -9, 9) : 0)
  kgain:k = portk(want, time)
  aoL:a = eqfil(aL, freq, freq * 0.7, ampdb(kgain - shift))
  aoR:a = eqfil(aR, freq, freq * 0.7, ampdb(kgain - shift))
  ksum:k = kdb
  gains:k = kgain
  if num < bands - 1 then
  aoL, aoR, more:k, moreg:k Bands aoL, aoR, ain, amount, slope, mean, shift, time, bands, num + 1
  ksum += more
  gains += moreg
  endif
  xout aoL, aoR, ksum, gains
endop

instr 1
  amount:k init 0.8              // How far towards the line, 0 to 1
  slope:k init 1.5               // The line falls, in decibels for each octave, 0 to 5
  time:k init 1.5                // How slowly, in seconds, .2 to 10
  kout:k init 0                  // Output, -12 to 12
  aL:a, aR:a diskin2 "mix-song.wav", 1, p2, 1
  mean:k init -30
  shift:k init 0                 // the eight corrections together are zero: only the balance changes
  aoL:a, aoR:a, ksum:k, gains:k Bands aL, aR, (aL + aR) * 0.5, amount, slope, mean, shift, time, 8
  shift = gains / 8
  mean = port(ksum / 8, 1, -30)  // the line lies in the middle of all eight
  outs tanh(aoL * ampdb(kout)), tanh(aoR * ampdb(kout))
endin

instr 2                          // the same music without the effect, to compare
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
