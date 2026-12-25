<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-padsynth-keys-modern.csd: PADsynth in the Orchestra
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_blue_auto0@global:k init 0.0009999999
g_blue_auto1@global:k init 1.3235793114
g_blue_auto2@global:k init 0
g_blue_auto3@global:k init 0.4931077361
g_blue_auto4@global:k init 0.1123814806
g_blue_auto5@global:k init 0.1966840029
g_blue_auto6@global:k init 9.4096012115
g_blue_auto7@global:k init 0.0157005787
g_blue_auto8@global:k init 0.4931077361
g_blue_auto9@global:k init 1

g_padsynth_1@global:i = 0
g_padsynth_2@global:i = 0

opcode panner(Panpos:k):(k, k)

  // sin/cos taper, constant power.
  Panpos = Panpos / 2

  Panpos = Panpos * 3.14159265359 * 0.5
  Left:k = sqrt(2) / 2 * (cos(Panpos) - sin(Panpos))
  Right:k = sqrt(2) / 2 * (cos(Panpos) + sin(Panpos))
  xout Left, Right

endop
opcode getFrequency(pch:i):i

  iout:i = (pch < 15 ? cpspch(pch) : pch)

  xout iout

endop
opcode mvpEnvelope(atk:i, dec:i, sus:i, rel:i):k

  ifrac:i = (atk + dec + rel) / p3
  if (ifrac > 1) then
  atk = atk / ifrac
  dec = dec / ifrac
  rel = rel / ifrac
  endif

  env:k = adsr:k(atk, dec, sus, rel)

  xout env

endop
opcode clipi(val:i, imin:i, imax:i):i

  if val < imin then
  val = imin
  elseif val > imax then
  val = imax
  endif

  xout val

endop

instr 1                  // PadSynth
  freq:i = getFrequency(p4)
  amp:i = ((p5 > 0) ? 0dbfs * p5 : ampdbfs(p5)) * ampdb(0.0)

  env:k = mvpEnvelope(i(g_blue_auto0), i(g_blue_auto1), i(g_blue_auto4), i(g_blue_auto3))

  random_phase_start:i = 0
  stereo_phase:i = 1

  if g_padsynth_1 == 0 then
  bandtype:i = 4
  spec_len:i = 2^18
  basefreq:i = 440       // can be lower or higher frequency; close to played frequency is said to be best
  bw_cents:i = 56.96943  // width of the peaks, 100 is whole note
  ibw:i = (2^(bw_cents / 1200) - 1) * basefreq / (2 * sr)
  nr_harm:i = 15
  odd_harmonics:i = 1    // 0 for harmonics 1, 2, 3, ...; 1 for 1, 3, 5, ...
  divide_by_harmonic:i = 0
  detune:i = 0.090272054

  // create spectrum table, initially filled with 0:
  g_spectrum@global:i = ftgentmp(0, 0, spec_len * 4, 7, 0, spec_len * 4, 0)

  i_amps:i = ftgentmp(0, 0, 16, 2, 0.7600046992, 0.6199994683, 0.9399998784, 0.4400023818, 0.0600003302, 0.8499968648, 0.0899999291, 0.8199964762, 0.3199984133, 0.9400014281, 0.3000001907, 0.120003365, 0.1799997687, 0.5200006366, 0.9300042987)

  // fill in amplitudes and phases:
  harm:i = 1
harm_loop:
  if odd_harmonics == 0 then
  freq_i:i = basefreq * (harm + detune * (harm - 1)) / sr
  else
  freq_i = basefreq * (2 * harm - 1 + detune * (harm - 1)) / sr
  endif
  harm_amp:i = table:i(harm - 1, i_amps)
  if divide_by_harmonic != 0 then
  harm_amp = harm_amp / harm
  endif
  bw_i:i = ibw * harm^0.58764285
  if bandtype == 2 then
  pos:i = floor((freq_i - bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor((freq_i + bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  elseif bandtype == 3 then
  pos = floor((freq_i - bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor(freq_i * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor((freq_i + bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  elseif bandtype == 4 || bandtype == 5 then
  // gaussian and gaussian*x
  threshhold:i = 0.0001
  if threshhold * bw_i / abs(harm_amp) < 1 then
  pos = floor(spec_len * (freq_i - bw_i * sqrt(-log(threshhold * bw_i / abs(harm_amp)))))
  pos = clipi(pos, 0, spec_len)
  end:i = floor(spec_len * (freq_i + bw_i * sqrt(-log(threshhold * bw_i / abs(harm_amp)))))
  end = clipi(end, 0, spec_len)
gauss_fill_loop:
  ix:i = pos / spec_len - freq_i
  val:i = harm_amp * exp(-ix * ix / (bw_i * bw_i)) / bw_i
  if bandtype == 5 then
  val = val * ix
  endif
  pres:i = table:i(pos * 3, g_spectrum)
  tablew pres + val, pos * 3, g_spectrum
  loop_lt pos, 1, end, gauss_fill_loop
  endif
  elseif bandtype == 6 then
  // triangle
  center:i = floor(freq_i * spec_len + 0.5)

  pos = floor((freq_i - bw_i) * spec_len + 0.5)
  pos = clipi(pos, 0, spec_len)
  end = floor((freq_i + bw_i) * spec_len + 0.5)
  end = clipi(end, 0, spec_len)
triangle_fill_loop:
  val = harm_amp * (bw_i * spec_len - abs(pos - center)) / (bw_i * spec_len)
  pres = table:i(pos * 3, g_spectrum)
  tablew pres + val, pos * 3, g_spectrum
  loop_lt pos, 1, end, triangle_fill_loop
  elseif bandtype == 8 then
  // block
  pos = floor((freq_i - bw_i) * spec_len)
  pos = clipi(pos, 0, spec_len)
  end = floor((freq_i + bw_i) * spec_len)
  end = clipi(end, 0, spec_len)
block_fill_loop:
  pres = table:i(pos * 3, g_spectrum)
  tablew pres + harm_amp, pos * 3, g_spectrum
  loop_lt pos, 1, end, block_fill_loop
  endif
  loop_le harm, 1, nr_harm, harm_loop
  pos = 0
fill_loop:
  pres = table:i(pos * 3, g_spectrum)
  tablew pos, pos * 3 + 1, g_spectrum
  tablew rnd(1), pos * 3 + 2, g_spectrum
  loop_lt pos, 1, spec_len, fill_loop

  // inverse fourier transform
  g_padsynth_1 = ftgen(0, 0, spec_len, 33, g_spectrum, spec_len, 1)
  endif

  if random_phase_start != 0 then
  phase:i = rnd(1)
  else
  phase = 0
  endif

  kpan:k = g_blue_auto2

  if stereo_phase == 0 then
  sig:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_1, phase)
  sig = sig * env
  left:k, right:k panner kpan
  outc sig * left, sig * right
  else
  sig1:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_1, phase)
  sig2:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_1, phase + 0.5)
  left, right panner kpan
  outc sig1 * env * left, sig2 * env * right
  endif

endin

instr 2                  // PadSynth - frozen
  freq:i = getFrequency(p4)
  amp:i = ((p5 > 0) ? 0dbfs * p5 : ampdbfs(p5)) * ampdb(0.0)

  env:k = mvpEnvelope(i(g_blue_auto5), i(g_blue_auto6), i(g_blue_auto9), i(g_blue_auto8))

  random_phase_start:i = 0
  stereo_phase:i = 1

  if g_padsynth_2 == 0 then
  bandtype:i = 8
  spec_len:i = 2^18
  basefreq:i = 440       // can be lower or higher frequency; close to played frequency is said to be best
  bw_cents:i = 165.35545 // width of the peaks, 100 is whole note
  ibw:i = (2^(bw_cents / 1200) - 1) * basefreq / (2 * sr)
  nr_harm:i = 15
  odd_harmonics:i = 0    // 0 for harmonics 1, 2, 3, ...; 1 for 1, 3, 5, ...
  divide_by_harmonic:i = 1
  detune:i = -0.04040152

  // create spectrum table, initially filled with 0:
  g_spectrum = ftgentmp(0, 0, spec_len * 4, 7, 0, spec_len * 4, 0)

  i_amps:i = ftgentmp(0, 0, 16, 2, 0.2099988759, 0.4800026119, 0.5700012445, 0.1200010478, 0.3800012171, 0.4399985075, 0.980001688, 0.6699983478, 0.7800044417, 0.409996599, 0.7500039339, 0.3500010371, 0.6300029755, 0.4500024319, 0.4699997902)

  // fill in amplitudes and phases:
  harm:i = 1
harm_loop:
  if odd_harmonics == 0 then
  freq_i:i = basefreq * (harm + detune * (harm - 1)) / sr
  else
  freq_i = basefreq * (2 * harm - 1 + detune * (harm - 1)) / sr
  endif
  harm_amp:i = table:i(harm - 1, i_amps)
  if divide_by_harmonic != 0 then
  harm_amp = harm_amp / harm
  endif
  bw_i:i = ibw * harm^1.8130714
  if bandtype == 2 then
  pos:i = floor((freq_i - bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor((freq_i + bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  elseif bandtype == 3 then
  pos = floor((freq_i - bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor(freq_i * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  pos = floor((freq_i + bw_i) * spec_len)
  if pos >= 0 && pos < spec_len then
  tablew harm_amp, pos * 3, g_spectrum
  endif
  elseif bandtype == 4 || bandtype == 5 then
  // gaussian and gaussian*x
  threshhold:i = 0.0001
  if threshhold * bw_i / abs(harm_amp) < 1 then
  pos = floor(spec_len * (freq_i - bw_i * sqrt(-log(threshhold * bw_i / abs(harm_amp)))))
  pos = clipi(pos, 0, spec_len)
  end:i = floor(spec_len * (freq_i + bw_i * sqrt(-log(threshhold * bw_i / abs(harm_amp)))))
  end = clipi(end, 0, spec_len)
gauss_fill_loop:
  ix:i = pos / spec_len - freq_i
  val:i = harm_amp * exp(-ix * ix / (bw_i * bw_i)) / bw_i
  if bandtype == 5 then
  val = val * ix
  endif
  pres:i = table:i(pos * 3, g_spectrum)
  tablew pres + val, pos * 3, g_spectrum
  loop_lt pos, 1, end, gauss_fill_loop
  endif
  elseif bandtype == 6 then
  // triangle
  center:i = floor(freq_i * spec_len + 0.5)

  pos = floor((freq_i - bw_i) * spec_len + 0.5)
  pos = clipi(pos, 0, spec_len)
  end = floor((freq_i + bw_i) * spec_len + 0.5)
  end = clipi(end, 0, spec_len)
triangle_fill_loop:
  val = harm_amp * (bw_i * spec_len - abs(pos - center)) / (bw_i * spec_len)
  pres = table:i(pos * 3, g_spectrum)
  tablew pres + val, pos * 3, g_spectrum
  loop_lt pos, 1, end, triangle_fill_loop
  elseif bandtype == 8 then
  // block
  pos = floor((freq_i - bw_i) * spec_len)
  pos = clipi(pos, 0, spec_len)
  end = floor((freq_i + bw_i) * spec_len)
  end = clipi(end, 0, spec_len)
block_fill_loop:
  pres = table:i(pos * 3, g_spectrum)
  tablew pres + harm_amp, pos * 3, g_spectrum
  loop_lt pos, 1, end, block_fill_loop
  endif
  loop_le harm, 1, nr_harm, harm_loop
  pos = 0
fill_loop:
  pres = table:i(pos * 3, g_spectrum)
  tablew pos, pos * 3 + 1, g_spectrum
  tablew rnd(1), pos * 3 + 2, g_spectrum
  loop_lt pos, 1, spec_len, fill_loop

  // inverse fourier transform
  g_padsynth_2 = ftgen(0, 0, spec_len, 33, g_spectrum, spec_len, 1)
  endif

  if random_phase_start != 0 then
  phase:i = rnd(1)
  else
  phase = 0
  endif

  kpan:k = g_blue_auto7

  if stereo_phase == 0 then
  sig:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_2, phase)
  sig = sig * env
  left:k, right:k panner kpan
  outc sig * left, sig * right
  else
  sig1:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_2, phase)
  sig2:a = oscili:a(amp, freq * (sr / spec_len / basefreq), g_padsynth_2, phase + 0.5)
  left, right panner kpan
  outc sig1 * env * left, sig2 * env * right
  endif

endin
</CsInstruments>
<CsScore>
i 1 0 2 5.00 -10
i 1 + 2 7.00 -10
i 1 + 2 9.00 -10

i 2 8 2 5.00 -10
i 2 + 2 7.00 -10
i 2 + 2 9.00 -10

e
</CsScore>
</CsoundSynthesizer>
