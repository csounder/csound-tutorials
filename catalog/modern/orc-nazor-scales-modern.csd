<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-nazor-scales-modern.csd: Scales for Beating FM
// Unknown author. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 10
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

instr 2
  freq:i = cpspch(p4)
  mod:i = 5                             // foscili modulator ratio
  tatt:i = 0.03                         // fundamental attack time
  car:i = 3                             // foscili carrier ratio
  attfreq:i = freq / 2                  // frequency of attack transient
  attdur:i = 0.03                       // duration of " "
  fazrate:i = 4                         // speed of beating vibrato
  vibamp:i = freq * 0.02                // depth of " " scaled to fundamental frequency
  revrate:i = p3 * 0.6                  // 60% of note duration is the reverberation time
  durt:i = p3 - revrate
  revamp:i = 0.2                        // amplitude scaling of reverb
  attfac:i = p5 / 256                   // velocity scaling of attack transient amplitude
  attamp:i = table:i(attfac, 14)
  ndxfac:i = (octpch(p4) - 5) * 18.29   // scaling of foscili index
  ndxfac = (ndxfac <= 0 ? 0.001 : ndxfac)
  ndxfac = (ndxfac >= 128 ? 128 : ndxfac)
  ndx:i = table:i(ndxfac, 11)
  tamp:i = (1 - attamp - revamp) * 0.9  // amplitude scaling of components
  fazamp:i = (1 - attamp - revamp) * 0.6

  gate:k = envlpx:k(1, tatt, durt, p6, 9, p7, 0.01)
  carfac:k = (gate * p5) / 256          // carrier factor scaling
  cardev:k = tablei:k(carfac, 10)
  carf:k = car + cardev
  sig:a = foscili(tamp, freq, carf, mod, ndx, 1) // sound generation units
  atgate:k = oscil1i(0, attamp, attdur, 12)
  att:a = oscili:a(atgate, attfreq, 13)
  vib:k = oscili:k(vibamp, fazrate, 1)  // beating vibrato
  fazer:a = foscili(fazamp, freq + vib, carf, mod, ndx, 1)
  revin:a = (fazer + sig) * gate        // reverb scaling and production
  sus:a = reverb(revin, revrate)
  if (p8 == 1) goto flipflop            // stereo placement
  outs (revin + att) * p5, (sus * revamp) * p5
  if (p8 != 1) goto contin
flipflop:
  outs (sus * revamp) * p5, (revin + att) * p5
contin:
endin
</CsInstruments>
<CsScore>
// tables by the author, notes written for this library
i 2 0   1.6 6.00 .117 .2 .7 0
i 2 0.4 1.6 6.02 .117 .2 .7 1
i 2 0.8 1.6 6.03 .117 .2 .7 0
i 2 1.2 1.6 6.05 .117 .2 .7 1
i 2 1.6 1.6 6.07 .117 .2 .7 0
i 2 2   1.6 6.08 .117 .2 .7 1
i 2 2.4 1.6 6.10 .117 .2 .7 0
i 2 2.8 1.6 7.00 .117 .2 .7 1
i 2 3.6 1.6 7.02 .117 .2 .7 0
i 2 4   1.6 7.03 .117 .2 .7 1
i 2 4.4 1.6 7.05 .117 .2 .7 0
i 2 4.8 1.6 7.07 .117 .2 .7 1
i 2 5.2 1.6 7.08 .117 .2 .7 0
i 2 5.6 1.6 7.10 .117 .2 .7 1
i 2 6   1.6 8.00 .117 .2 .7 0
i 2 6.4 1.6 8.02 .117 .2 .7 1
i 2 7.2 1.6 8.03 .117 .2 .7 0
i 2 7.6 1.6 8.05 .117 .2 .7 1
i 2 8   1.6 8.07 .117 .2 .7 0
i 2 8.4 1.6 8.08 .117 .2 .7 1
i 2 8.8 1.6 8.10 .117 .2 .7 0
i 2 9.2 1.6 9.00 .117 .2 .7 1
e
</CsScore>
</CsoundSynthesizer>
