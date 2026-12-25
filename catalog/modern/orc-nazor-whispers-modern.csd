<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-nazor-whispers-modern.csd: Whistling Noise
// Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, 9, .4, 1, 0)
Tab3@global:i = ftgen(3, 0, 512, 10, 1, .1, .4, .1, .2, .3, .4, .3, .2, .1)
Tab4@global:i = ftgen(4, 0, 512, 10, 0, 0, .4, 0, 0, .2, 0, .1, .2, .3, .4, .5, .6, .7, .8, .9)
Tab5@global:i = ftgen(5, 0, 129, 9, .5, 1, 0)
Tab6@global:i = ftgen(6, 0, 129, 7, .4, 50, .4, 50, .15, 29, .1)
Tab7@global:i = ftgen(7, 0, 129, 7, 0, 129, 1)
Tab8@global:i = ftgen(8, 0, 129, 9, .22, 1, 90)
Tab9@global:i = ftgen(9, 0, 129, 9, .4, 1, 0)
Tab10@global:i = ftgen(10, 0, 129, 5, .0001, 128, .01)
Tab11@global:i = ftgen(11, 0, 129, 6, 1, 12, 2, 58, 5, 30, 3, 28, .5)
Tab12@global:i = ftgen(12, 0, 129, 9, .5, 1, 0)
Tab13@global:i = ftgen(13, 0, 513, 10, 0, .3, .1, .1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .1, .2, .3, .4, .5, .4, 3., 2., .1)
Tab14@global:i = ftgen(14, 0, 129, 5, .1, 128, .4)

instr 3
  fac1:i = 2                                  // partial numbers
  fac2:i = 3
  fac3:i = 5
  fund:i = cpspch(p4)
  freq1:i = fund * fac1                       // three partials
  freq2:i = fund * fac2
  freq3:i = fund * fac3
  frf:i = p8                                  // frequency of filter vibrato
  ndur:i = p3 * 0.7                           // actual "note" duration (minus reverb time)
  rise:i = ndur * 0.4                         // attack speed
  dec:i = ndur * 0.1                          // decay
  vibwth:i = p7                               // filter vibrato amplitude (width) in CPS at ifreq
  noysamp:i = 0.03                            // whitenoise amplitude scaled
  iq:i = p6                                   // filter "q"

  kq:k = oscil1i(ndur * 0.1, iq, dec, 8)      // change q near end of instrument
  bw1:k = freq1 / kq
  bw2:k = freq2 / kq
  bw3:k = freq3 / kq
  ngate:k = envlpx:k(p5, rise, ndur, dec, 7, 1, 0.01) // indur envelope
  noys:a = rand:a(noysamp * ngate)            // whitenoise
  vib1:k = oscil:k(vibwth, frf, 1)            // vibrato for filters
  vib2:k = oscil:k(vibwth * 1.27, frf * 1.2, 1)
  vib3:k = oscil:k(vibwth * 0.73, frf * 0.57, 1)
  raw1:a = reson(noys, freq1 + vib1, bw1, 2)  // fundamental filters and balance statements
  raw2:a = reson(noys, freq1 + vib2, bw1, 2)
  raw3:a = reson(noys, freq1 + vib3, bw1, 2)
  fnoy1:a = reson(raw1, freq1 + vib1, bw1, 2)
  fnoy2:a = reson(raw2, freq1 + vib2, bw1, 2)
  fnoy3:a = reson(raw3, freq1 + vib3, bw1, 2)
  vib4:k = vib1 * fac2                        // vibrato scaling
  vib5:k = vib2 * fac2
  vib6:k = vib3 * fac2
  raw4:a = reson(noys, freq2 + vib4, bw2, 2)  // second harmonic filters and balance statements
  raw5:a = reson(noys, freq2 + vib5, bw2, 2)
  raw6:a = reson(noys, freq2 + vib6, bw2, 2)
  fnoy4:a = reson(raw4, freq2 + vib4, bw2, 2)
  fnoy5:a = reson(raw5, freq2 + vib5, bw2, 2)
  fnoy6:a = reson(raw6, freq2 + vib6, bw2, 2)
  vib7:k = vib1 * fac3                        // more vibrato scaling
  vib8:k = vib2 * fac3
  vib9:k = vib3 * fac3
  raw7:a = reson(noys, freq3 + vib7, bw3, 2)  // third harmonic filters and balance statements
  raw8:a = reson(noys, freq3 + vib8, bw3, 2)
  raw9:a = reson(noys, freq3 + vib9, bw3, 2)
  fnoy7:a = reson(raw7, freq3 + vib7, bw3, 2)
  fnoy8:a = reson(raw8, freq3 + vib8, bw3, 2)
  fnoy9:a = reson(raw9, freq3 + vib9, bw3, 2)
  ccombu:a = (fnoy3 + fnoy6 + fnoy9)
  rcombu:a = (fnoy1 + fnoy4 + fnoy7)
  lcombu:a = (fnoy2 + fnoy5 + fnoy8)
  ccombb:a = balance(ccombu, noys)
  rcombb:a = balance(rcombu, noys)
  lcombb:a = balance(lcombu, noys)
  rcomb:a = rcombb + ccombb * 0.707
  lcomb:a = lcombb + ccombb * 0.707
  rsig:a = reverb(lcomb, p3)
  lsig:a = reverb(rcomb, p3)
  rgate:k = linen:k(1, 0.01, p3, p3 * 0.3)    // reverb envelope
  outs (rsig * rgate) + rcomb, (lsig * rgate) + lcomb
endin
</CsInstruments>
<CsScore>
// the first note is by the author, the others were written for this library
i 3 1  20 5.11 .65  100 20 .5
i 3 6  12 6.06 .52  60  12 1.5
i 3 11 12 7.02 .433 40  25 .3
i 3 16 14 6.11 .433 80  8  .8
e
</CsScore>
</CsoundSynthesizer>
