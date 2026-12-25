<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-nazors-fazor-modern.csd: Nazor's Fazor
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

instr 1
  famp:i = p9                                       // relative amplitude of attack transient
  vibamp:i = (1 - p9) / 2                           // relative amplitude of phasing component
  amp:i = vibamp                                    // relative amplitude of fundamental timbre
  freq:i = cpspch(p4)
  func:i = 3                                        // fundamental timbre function
  arand:i = 0.1
  freqrand:i = 15
  freqvib:i = p7
  frise:i = 0.02                                    // attack transient speed
  iat:i = 0.01                                      // fund. attack speed
  dec:i = p6
  delt:i = 0.2                                      // delay time
  fazamp:i = 0.09                                   // phasing amplitude
  atten:i = p8
  ifazvib:i = p11                                   // phasing speed
  // p10 is crude stereo placement

  gate:k = envlpx:k(p5, iat, p3, dec, 2, atten, 0.01) // phasing instrument envelope
  fac:i = table:i(freq, 6)                          // vibrato scaling
  fgate:k = oscil1i(0, famp, frise, 5)              // attack envelope
  krand:k = randi:k(arand, freqrand, -1)            // vibrato random factor
  vib:k = oscil:k(krand + fac, freqvib + krand, 1)  // "beating" vibrato
  afazvib:a = oscili:a(fazamp, ifazvib, 1)          // phasing vibrato
  form:a = oscili:a(fgate, freq, 4)                 // 3 phasing instrument components
  vibsig:a = oscili:a(vibamp, freq + vib, func)
  sig:a = oscili:a(amp, freq, func)
  trango:k = oscil1i(0, 1, p3 * 0.2, 7)             // transient removal gate for delayed signal
  delin:a = (sig + vibsig) * trango
  delsig:a delayr delt                              // delay for phase filtering
  phasig:a = deltapi(delt - fazamp + afazvib - 0.0001) // scaled to within defined limits
  delayw delin
  if (p10 == 1) goto flipflop
  outs (vibsig + sig + form) * gate * 2, phasig * gate * 2
  if (p10 != 1) goto contin
flipflop:
  outs phasig * gate * 2, (vibsig + sig + form) * gate * 2
contin:
endin
</CsInstruments>
<CsScore>
// tables by the author, notes written for this library
i 1 0    3 7.00 .275 .5 4.5 .8 .4 0 0.3
i 1 1.5  3 7.07 .275 .5 5   .8 .4 1 0.5
i 1 3    3 8.02 .275 .5 3   .8 .4 0 0.2
i 1 4.5  4 8.03 .275 .5 4.5 .8 .4 1 0.3
i 1 6.75 3 7.10 .275 .5 5   .8 .4 0 0.5
i 1 8.25 2 8.05 .275 .5 3   .8 .4 1 0.2
i 1 9    2 8.07 .275 .5 4.5 .8 .4 0 0.3
i 1 9.75 4 8.10 .275 .5 5   .8 .4 1 0.5
i 1 12   5 7.00 .275 .5 3   .8 .4 0 0.2
i 1 12   5 7.07 .275 .5 4.5 .8 .4 1 0.3
i 1 12   5 8.03 .275 .5 5   .8 .4 0 0.5
e
</CsScore>
</CsoundSynthesizer>
