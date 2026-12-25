<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-waveguide-johnson-modern.csd: A Waveguide in Tune
// Aaron Krister Johnson. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// ; scale amplitude:

instr 1

  // Fork of pluck/waveguide code originally from Victor Lazzarini
  // ideas taken from 'guitar.csd'

  amp:i = ampdb(p4)                 // amplitude (dB)
  pch:i = p5                        // fundamental
  panr:i = sqrt(p6)
  panl:i = sqrt(1 - p6)
  mix:i = p7
  // extra user parameters
  att:i = p8
  dec:i = p9
  sus:i = p10
  rel:i = p11
  exccf:i = p12
  wgdec:i = p13                     // decay factor in dB/sec
  pkpos:i = p14                     // pick-up position
  // end extra user parameters

  ipi:i = -4 * taninv(-1)           // constant for PI
  dts:i = sr / pch                  // total delay time (samples)
  dtt:i = int(sr / pch)             // truncated delay time
  idel:i = dts / sr                 // delay time (secs)
  fac:i = 1                         // decay shortening factor (fdb gain)
  is:i = 0.5                        // loss filter coefficient
  igf:i = pow:i(10, -wgdec / (20 * pch)) // gain required for a certain decay
  ig:i = cos(ipi * pch / sr)        // unitary gain with s=0.5

  // conditional branching based on decay:
  if igf > ig igoto stretch         // if decay needs lengthening
  fac = igf / ig                    // if decay needs shortening
  goto resume

stretch:
  cosfun:i = cos(2 * ipi * pch / sr)
  ia:i = 2 - 2 * cosfun
  ib:i = 2 * cosfun - 2
  ic:i = 1 - igf * igf
  id:i = sqrt(ib * ib - 4 * ia * ic)
  is1:i = (-ib + id) / (ia * 2)
  is2:i = (-ib - id) / (ia * 2)
  is = (is1 < is2 ? is1 : is2)

resume:
  ax1:a init 0                      // filter delay variable
  px1:a init 0                      // allpass fwd delay variable
  py1:a init 0                      // allpass fdb delay variable

  dtt = ((dtt + is) > (dts) ? dtt - 1 : dtt)
  ifd:i = (dts - (dtt + is))        // fractional delay
  coef:i = (1 - ifd) / (1 + ifd)    // allpass coefficient

  // noise for excitation
  excenv:k = linseg:k(0, att, amp, dec, sus * amp, p3 - (att + dec + rel), sus * amp, 0.01, 0)
  anoise:a = pinkish(excenv)
  excr:a = tone(anoise, exccf)
  excr = balance(excr, anoise)

  // wguide
  wgamp:k = expsegr:k(0.001, 0.001, amp, p3 - (att + rel), amp, rel * 2, 0.001) // envelope
  dump:a delayr 1
  adel:a = deltapn(dtt)
  flt:a = (adel * (1 - is) + ax1 * is) * fac // LP filter
  ax1 = adel
  lps:a = coef * (flt - py1) + px1  // AP filter
  px1 = flt
  py1 = lps
  // pickup position stuff:
  pkpr:i = (1 - pkpos) * dtt
  pkpl:i = pkpos * dtt
  pkpr = (pkpr == 0 ? pkpl : pkpr)
  pkpl = (pkpl == 0 ? pkpr : pkpl)
  pkupr:a = deltapn(pkpr)           // right-going wave pickup
  pkupl:a = deltapn(pkpl)           // left-going wave pickup

  delayw lps + excr
  aout:a = dcblock((pkupr + pkupl))
  outs aout * wgamp * panl * mix, aout * wgamp * panr * mix
endin
</CsInstruments>
<CsScore>
i 1 0   7.5 -1 450        .25 .31 0.207 0 0 3.3 700  7  0.05
i 1 0   7.5 -1 800        .75 .31 0.207 0 0 3.3 700  7  0.05
i 1 0.3 7.5 -1 200        .05 .51 0.067 0 0 3.3 900  7  0.25
i 1 0.3 7.5 -1 350        .95 .51 0.067 0 0 3.3 900  7  0.25
i 1 5   7.5 -2 450        .25 .31 0.207 0 0 3.3 700  10 0.05
i 1 5   7.5 -2 800        .75 .31 0.207 0 0 3.3 700  10 0.05
i 1 5.3 7.5 -2 200        .05 .51 0.067 0 0 3.3 900  11 0.25
i 1 5.3 7.5 -2 350        .95 .51 0.067 0 0 3.3 900  11 0.25
i 1 5.6 1.5 -4 560.25     .05 .4  0.05  . . 1.3 1700 15 0.05
i 1 5.6 1.5 -4 900        .95 .   .     . . 1.3 1700 15 0.05
i 1 5.9 1.5 -4 653.625    .05 .   .     . . 1.3 1700 15 0.05
i 1 5.9 1.5 -4 1143.84375 .95 .   .     . . 1.3 1700 15 0.05
i 1 6.2 1.5 -4 490.21875  .05 .   .     . . 1.3 1700 15 0.05
i 1 6.2 1.5 -4 898.734375 .95 .   .     . . 1.3 1700 15 0.05
i 1 6.5 7.5 -2 450        .25 .31 0.207 0 0 3.3 700  7  0.05
i 1 6.5 7.5 -2 800        .75 .31 0.207 0 0 3.3 700  7  0.05
i 1 6.9 7.5 -2 200        .05 .51 0.067 0 0 3.3 900  7  0.25
i 1 6.9 7.5 -2 350        .95 .51 0.067 0 0 3.3 900  7  0.25
</CsScore>
</CsoundSynthesizer>
