<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-eq-modern.csd: Three-Band Equalizer
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// biquadratic equalizer filter
// coded by hans mikelson november 1998

zakinit 30, 30

// 1 band parametric equalizer by robert bristow-johnson
instr 10

  ifc:i = p4                                    // Center Frequency
  ibw:i = p5                                    // Band Width in Octaves
  igain:i = p6                                  // Gain/Cut in dB

  omega0:i = 2 * taninv(ifc * 6.5 / 2 / sr)     // I seem to have to multiply by 6.5 to get Fc correct?
  gamma:i = sinh(log(2) / 2 * ibw * omega0 / sin(omega0)) * sin(omega0) // Gamma as defined in the paper
  ik:i = ampdb(igain)                           // Convert dB to Amplitude

  grtk:i = gamma * sqrt(ik)                     // Calculate in advance
  gortk:i = gamma / sqrt(ik)                    // to save time

  kb0:k = 1 + grtk                              // Compute the coefficients
  kb1:k = -2 * cos(omega0)
  kb2:k = 1 - grtk
  ka0:k = 1 + gortk
  ka1:k = kb1
  ka2:k = 1 - gortk

  sig:a = rand:a(0.305)                         // Random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // Biquad filter
  outs aout, aout                               // Output the results

endin

// low shelf by chris townsend converted to csound by hans mikelson
instr 11

  ifc:i = p4                                    // Center / Shelf
  iq:i = p5                                     // Quality factor sqrt(.5) is no resonance
  igain:i = p6                                  // Gain/Cut in dB
  i2pi:i = 2 * 3.14159265

  omega0:i = i2pi * ifc / sr
  ik:i = tan(omega0 / 2)
  iv:i = ampdb(igain)                           // Convert dB to Amplitude

  kb0:k = 1 + sqrt(2 * iv) * ik + iv * ik * ik  // Compute the coefficients
  kb1:k = 2 * (iv * ik * ik - 1)
  kb2:k = 1 - sqrt(2 * iv) * ik + iv * ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = 2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // Random number source for testing

  // aout    biquad    asig, kb0, kb1, kb2, ka0, ka1, ka2  ; Biquad filter
  aout:a = pareq(sig, ifc, iv, iq, 1)
  outs aout, aout                               // Output the results

endin

// high shelf by hans mikelson derived from low shelf by chris townsend
instr 12

  ifc:i = p4                                    // Center / Shelf
  iq:i = p5                                     // Quality factor sqrt(.5) is no resonance
  igain:i = p6                                  // Gain/Cut in dB
  ipi:i = 3.14159265
  i2pi:i = 2 * ipi

  omega0:i = i2pi * ifc / sr
  ik:i = tan((ipi - omega0) / 2)
  iv:i = ampdb(igain)                           // Convert dB to Amplitude

  kb0:k = 1 + sqrt(2 * iv) * ik + iv * ik * ik  // Compute the coefficients
  kb1:k = -2 * (iv * ik * ik - 1)
  kb2:k = 1 - sqrt(2 * iv) * ik + iv * ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = -2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // Random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // Biquad filter

  outs aout, aout                               // Output the results

endin

// peaking EQ by chris townsend converted to csound by hans mikelson
instr 13

  ifc:i = p4                                    // Center / Shelf
  iq:i = p5                                     // Quality factor
  igain:i = p6                                  // Gain/Cut in dB
  ipi:i = 3.14159265
  i2pi:i = 2 * ipi

  omega0:i = i2pi * ifc / sr
  ik:i = tan(omega0 / 2)
  iv:i = ampdb(igain)                           // Convert dB to Amplitude

  kb0:k = 1 + iv * ik / iq + ik * ik            // Compute the coefficients
  kb1:k = 2 * (ik * ik - 1)
  kb2:k = 1 - iv * ik / iq + ik * ik
  ka0:k = 1 + ik / iq + ik * ik
  ka1:k = 2 * (ik * ik - 1)
  ka2:k = 1 - ik / iq + ik * ik

  sig:a = rand:a(0.153)                         // Random number source for testing

  aout:a = biquad(sig, kb0, kb1, kb2, ka0, ka1, ka2) // Biquad filter

  outs aout, aout                               // Output the results

endin

// three band equalizer by hans mikelson
instr 14

  chin:i = p4
  fcl:i = p5                                    // Low shelf f
  iql:i = p6                                    // Quality factor sqrt(.5) is no resonance
  gainl:i = p7                                  // Gain/Cut in dB
  fcc:i = p8                                    // EQ fc
  iqc:i = p9                                    // Quality factor
  gainc:i = p10                                 // Gain/Cut in dB
  fch:i = p11                                   // High shelf f
  iqh:i = p12                                   // Quality factor
  gainh:i = p13                                 // Gain/Cut in dB
  ipi:i = 3.14159265
  i2pi:i = 2 * ipi

  sig:a = zar(chin)                             // Random number source for testing

  // low shelf
  omega0l:i = i2pi * fcl / sr
  ikl:i = tan(omega0l / 2)
  ivl:i = ampdb(gainl)                          // Convert dB to Amplitude
  b0l:k = 1 + sqrt(2 * ivl) * ikl + ivl * ikl * ikl // Compute the coefficients
  b1l:k = 2 * (ivl * ikl * ikl - 1)
  b2l:k = 1 - sqrt(2 * ivl) * ikl + ivl * ikl * ikl
  a0l:k = 1 + ikl / iql + ikl * ikl
  a1l:k = 2 * (ikl * ikl - 1)
  a2l:k = 1 - ikl / iql + ikl * ikl

  outl:a = biquad(sig, b0l, b1l, b2l, a0l, a1l, a2l) // Biquad filter

  // center frequency
  omega0c:i = i2pi * fcc / sr
  ikc:i = tan(omega0c / 2)
  ivc:i = ampdb(gainc)                          // Convert dB to Amplitude
  b0c:k = 1 + ivc * ikc / iqc + ikc * ikc       // Compute the coefficients
  b1c:k = 2 * (ikc * ikc - 1)
  b2c:k = 1 - ivc * ikc / iqc + ikc * ikc
  a0c:k = 1 + ikc / iqc + ikc * ikc
  a1c:k = 2 * (ikc * ikc - 1)
  a2c:k = 1 - ikc / iqc + ikc * ikc

  aoutc:a = biquad(outl, b0c, b1c, b2c, a0c, a1c, a2c) // Biquad filter

  // high shelf
  omega0h:i = i2pi * fch / sr
  ikh:i = tan((ipi - omega0h) / 2)
  ivh:i = ampdb(gainh)                          // Convert dB to Amplitude
  b0h:k = 1 + sqrt(2 * ivh) * ikh + ivh * ikh * ikh // Compute the coefficients
  b1h:k = -2 * (ivh * ikh * ikh - 1)
  b2h:k = 1 - sqrt(2 * ivh) * ikh + ivh * ikh * ikh
  a0h:k = 1 + ikh / iqh + ikh * ikh
  a1h:k = -2 * (ikh * ikh - 1)
  a2h:k = 1 - ikh / iqh + ikh * ikh

  aout:a = biquad(aoutc, b0h, b1h, b2h, a0h, a1h, a2h) // Biquad filter

  outs aout, aout                               // Output the results

endin

// low shelf by chris townsend converted to csound by hans mikelson
instr 15

  ifc:i = p4                                    // Center / Shelf
  iq:i = p5                                     // Quality factor sqrt(.5) is no resonance
  igain:i = p6                                  // Gain/Cut in dB
  iv:i = ampdb(igain)                           // Convert dB to Amplitude

  sig:a = rand:a(0.153)                         // Random number source for testing

  aout:a = pareq(sig, ifc, iv, iq, 1)
  outs aout, aout                               // Output the results

endin
</CsInstruments>
<CsScore>
//    sta  dur  fcenter  bandwidth(octaves)  boost/cut(db)
i 11 0 1 1000 .707 12
i 11 + . 5000 .707 12
i 11 . . 1000 .707 -12
i 11 . . 5000 .707 -12

i 12 4 1 1000 .707 12
i 12 + . 5000 .707 12
i 12 . . 1000 .707 -12
i 12 . . 5000 .707 -12

i 13 8 1 1000 .707 12
i 13 + . 5000 .707 12
i 13 . . 1000 .707 -12
i 13 . . 5000 .707 -12

//                      lowshelf        centerfqc         highshelf
//   STA DUR INCH FQC Q    GAIN FQC  Q    GAIN FQC  Q    GAIN
i 14 0   1   1    200 .707 12   3000 .707 12   8000 .707 12
</CsScore>
</CsoundSynthesizer>
