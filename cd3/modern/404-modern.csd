<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 404-modern.csd: Four in One
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 3. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // sine wave
Saw@global:i   = ftgen(2, 0, 8192, 10, 1, .5, .333, .25, .2, .167, .143, .125)  // eight partials of a sawtooth
Buzz@global:i  = ftgen(5, 0, 8192, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)  // twelve equal partials, for the string
Decay@global:i = ftgen(10, 0, 513, 5, 1, 512, .01)  // modulation index
Clip@global:i  = ftgen(11, 0, 8193, 7, .1, 4096, 1, 4096, .1)  // clipping level

instr 404
  num:i = p4                              // the key from the score, or...
  vel:i = p5
  midinoteonkey num, vel                  // ...from a MIDI keyboard
  freq:i = cpsmidinn(num)
  amp:i = vel / 128 * 0.12
  jump:i = p6                             // the modulation wheel chooses one of four instruments
  midicontrolchange 1, jump, 0, 4
  ctr1:k init p7                          // two more controllers scale their parameters
  midicontrolchange 2, ctr1, 0, 1
  ctr2:k init p8
  midicontrolchange 4, ctr2, 0, 1
  if jump > 1 goto two
  // simple oscillator plus amplitude envelope
  kmp:k = linenr:k(amp * 2, 0.01, 1, 0.03)
  a1:a = oscili:a(kmp, freq, 2)
  goto out1
two:
  if jump > 2 goto three
  // FM synthesis
  kmp = linenr:k(amp * 2, 0.04, 0.2, 0.03)
  ndx:k = oscil1i(0, 30, 0.6, 10)         // modulation index control
  a1 = foscili(kmp, freq * 0.25, 2, ctr1 * 4, ndx * ctr2, 1)
  goto out1
three:
  if jump > 3 goto four
  // ring modulation and clipping synthesis
  kmp = linenr:k(amp, 0.04, 0.2, 0.03)
  amp2:k = oscili:k(amp * 0.5, 0.25, 11)  // clipping control
  am1:a = oscili:a(kmp, freq, 1)          // carrier
  am2:a = oscili:a(kmp * ctr1 * 33, freq * ctr2 * 2 + 0.5, 1) // modulator
  a1 = am1 * am2                          // ring modulation
  a1 = limit:a(a1, -amp2, amp2)           // clip modulation
  a1 = a1 * amp / amp2                    // amplitude rescaling
  goto out1
four:
  // karplus-strong synthesis
  kmp = linenr:k(amp * 4, 0, 0.2, 0.03)
  a1 = pluck(kmp, freq, 10000, 5, 1)
out1:
  outall a1
endin
</CsInstruments>
<CsScore>
// ONE OSCILLATOR
//ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  0     3    48   110  1       0      0
i 404  0.4   2.6  55   110  1       0      0
i 404  0.8   2.2  64   110  1       0      0
i 404  1.2   1.8  72   110  1       0      0

// FM
//ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  3.4   3    48   110  2       0.25   0.3
i 404  3.8   2.6  55   110  2       0.25   0.3
i 404  4.2   2.2  64   110  2       0.25   0.3
i 404  4.6   1.8  72   110  2       0.25   0.3

// RING MODULATION AND CLIPPING
//ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  6.8   3    48   110  3       1      0.75
i 404  7.2   2.6  55   110  3       1      0.75
i 404  7.6   2.2  64   110  3       1      0.75
i 404  8     1.8  72   110  3       1      0.75

// KARPLUS-STRONG
//ins  strt  dur  key  vel  switch  ctrl1  ctrl2
i 404  10.2  3    48   110  4       0      0
i 404  10.6  2.6  55   110  4       0      0
i 404  11    2.2  64   110  4       0      0
i 404  11.4  1.8  72   110  4       0      0
</CsScore>
</CsoundSynthesizer>
