<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// etude2-modern.csd - Parameter Fields
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 4096, 10, 1)
Saw@global:i        = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Hanning@global:i    = ftgen(3, 0, 4097, 20, 2, 1)
Sing@global:i       = ftgen(4, 0, 0, 1, "sing.aif", 0, 0, 0)

instr 107
  amp:i  = p4
  freq:i = p5
  wave:i = p6

  sig:a = poscil(amp, freq, wave)
  outall(sig)
endin

instr 108
  amp:i     = p4
  freq:i    = p5
  carrier:i = p6
  mod:i     = p7
  index:i   = p8
  wave:i    = p9

  sig:a = foscili(amp, freq, carrier, mod, index, wave)
  outall(sig)
endin

instr 109
  amp:i       = p4
  freq:i      = p5
  harmonics:i = p6
  wave:i      = p7

  sig:a = buzz(amp, freq, harmonics, wave)
  outall(sig)
endin

instr 110
  amp:i    = p4
  freq:i   = p5
  buffer:i = p6                       // the pitch that sets the size of the string buffer
  start:i  = p7                       // starting waveform, 0 = noise
  method:i = p8                       // decay method

  sig:a = pluck(amp, freq, buffer, start, method)
  outall(sig)
endin

instr 111
  amp:i      = p4
  pitch:i    = p5
  density:i  = p6                     // grains per second
  ampOff:i   = p7                     // random amplitude added to each grain
  pitchOff:i = p8                     // random pitch added to each grain, in Hz
  grainDur:i = p9

  sig:a = grain(amp, pitch, density, ampOff, pitchOff, grainDur, p10, p11, p12)
  outall(sig)
endin

instr 112
  amp:i    = p4
  freq:i   = p5
  sample:i = p6

  sig:a = loscil:a(amp, freq, sample, 440)     // 440 = the pitch of the recording
  outall(sig)
endin

</CsInstruments>
<CsScore>
// instr 107: P-Field Oscil
//ins  strt  dur  amp   frq    wave
i 107  0     1    0.3   440    1
i 107  1.5   1    0.6   220    2
i 107  3     3    0.3   110    2
i 107  3.5   2.5  0.3   138.6  2
i 107  4     2    0.15  329.6  2
i 107  4.5   1.5  0.18  440    2

// instr 108: P-Field FM
//ins  strt  dur  amp   frq    c  m      index  wave
i 108  7     1    0.3   440    1  2      3      1
i 108  8.5   1    0.6   220    1  13     8      1
i 108  10    3    0.3   110    1  1      13     1
i 108  10.5  2.5  0.3   130.8  1  2.001  8      1
i 108  11    2    0.15  329.6  1  3.003  5      1
i 108  11.5  1.5  0.18  440    1  5.005  3      1

// instr 109: P-Field Buzz
//ins  strt  dur  amp   frq    #harm  wave
i 109  14    1    0.3   440    10     1
i 109  15.5  1    0.6   220    20     1
i 109  17    3    0.3   110    30     1
i 109  17.5  2.5  0.3   130.8  5      1
i 109  18    2    0.15  311.1  9      1
i 109  18.5  1.5  0.18  440    2      1

// instr 110: P-Field Waveguide
//ins  strt  dur  amp   frq    buf  wave  meth
i 110  21    1    0.3   440    440  2     1
i 110  22.5  1    0.6   220    220  0     1
i 110  24    3    0.3   110    55   0     1
i 110  24.5  2.5  0.3   138.6  110  2     1
i 110  25    2    0.15  329.6  220  0     3
i 110  25.5  1.5  0.18  440    55   2     3

// instr 111: P-Field Granular
//ins  strt  dur  amp   pitch  dens  ampoff  pchoff  gdur  wave  env  maxdur
i 111  28    3    0.12  440    55    0.12    10      .05   1     3    1
i 111  32    3    0.12  220    20    0.06    110     .08   1     3    1
i 111  35    4    0.03  110    1760  0       7040    .03   1     3    1

// instr 112: P-Field Wavetable
//ins  strt  dur    amp   frq    sample
i 112  39.5  4.62   0.3   220    4
i 112  41    2.31   0.3   440    4
i 112  44.5  1.155  0.3   880    4
i 112  46    4.62   0.3   220    4
i 112  47    2.31   0.3   440    4
i 112  48.5  2      0.27  554.4  4
i 112  49    1.5    0.21  659.2  4
i 112  49.5  1.15   0.18  880    4

</CsScore>
</CsoundSynthesizer>
