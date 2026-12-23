<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2505-modern.csd: Pulsar
// Hans Mikelson. From The Csound Book, CD-ROM chapter 25. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i  = ftgen(1, 0, 8192, 10, 1)  // SINE
Down@global:i  = ftgen(85, 0, 1024, -7, 1, 1024, 0)  // 1 TO 0
Up@global:i    = ftgen(86, 0, 1024, -7, 0, 1024, 1)  // 0 TO 1
InOut@global:i = ftgen(75, 0, 1024, -7, 0, 256, 1, 512, 1, 256, 0)  // FADE IN AND OUT

zakinit 50, 50                           // channels that connect the instruments

instr 3                                  // a slow sine wave for modulation
  dur:i = p3                             // duration
  amp:i = p4                             // amplitude
  fqc:i = p5                             // frequency
  phase:i = p6                           // phase offset
  ioutch:i = p7                          // output channel
  rad1:k = oscili:k(amp, fqc, 1, phase)  // sine wave oscillator
  kout:k = rad1 + 2 * amp                // make it positive
  zkw kout, ioutch                       // send it out on the k-channel
endin

instr 8                                  // pulsar
  dur:i = p3                             // duration
  iamp:i = p4                            // amplitude
  fqc:i = p5                             // frequency
  modch:i = p6                           // modulation channel
  pantab:i = p7                          // panner table
  amptab:i = p8                          // fader table
  mod:k = zkr(modch)                     // read the modulation
  kpan:k = oscili:k(1, 1 / dur, pantab)  // panner
  panl:k = sqrt(kpan)                    // pan left
  panr:k = sqrt(1 - kpan)                // pan right
  kamp:k = oscili:k(iamp, 1 / dur, amptab) // amplitude fader
  ka:k = 0.01 + mod                      // cardioid a
  kb:k = 0.1 + mod * 0.2                 // cardioid b
  cardi:a = oscil:a(kb, fqc, 1)          // cardioid curve
  ax1:a = oscil:a(ka + cardi, fqc, 1)    // convert from polar to
  ax:a = ax1
  ay:a = oscil:a(ka + cardi, fqc, 1, 0.25) // rectangular coordinates
  az:a = sqrt((1 - ax * ax) * ((1 - ay) + ay * cos(1 / (ax * ax + 0.01)))) - 1 // compute the surface
  aout:a = butterhp(az, 20)              // remove DC
  outch 1, aout * kamp * panl, 2, aout * kamp * panr // output stereo with panning and fading
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  amp   freq  phase  out
i 3    0     12   0.15  0.25  0      5
i 3    10    18   0.15  0.5   0      6
i 3    14    24   0.15  0.25  0      7
//ins  strt  dur  amp     freq  mod  pan  fade
i 8    0     12   0.5493  4     5    85   75
i 8    10    18   0.3967  8     6    86   75
i 8    14    24   0.3662  32    7    85   75
</CsScore>
</CsoundSynthesizer>
