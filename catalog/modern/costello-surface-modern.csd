<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-surface-modern.csd: Surface: A Meditation upon the Surface of a Sound
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 20
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 9, .5, 1, 0)
Tab2@global:i = ftgen(2, 0, 65536, -1, "apocalypse.aiff", 0, 4, 0)
Tab3@global:i = ftgen(3, 0, 1024, 19, .5, 1, 270, 1)
Tab4@global:i = ftgen(4, 0, 16384, 10, 1)

// surface.orc
// sean costello
// music 402
// march 11, 1999
// a meditation upon the surface of a sound.
// the sound is frozen in time, and the singularities that make up the sound
// are explored.
// gabor would be proud.
// unfortunately, the sound unexpectedly falls (or is pulled?) beneath
// the surface, to a watery grave.
// was it an accident?
// or was it the treacherous grip of architeuthis that interrupted
// our study of the quantum nature of sound?
// ok, i AM on sort of a giant squid kick lately.
// i ended up changing it so that the sound emerges from the water.
// "surfaces" from the water, if i may be so bold.
// does anyone actually read this?

ga1@global:a init 0               // sends output of time stretching instrument to reverb
ga2@global:a init 0               // ditto

instr 1

  windfun:i = 1                   // half-cosine
  sampfun:i = 2                   // apocalypse.aiff
  beg:i = 0                       // just copied from manual
  windsize:i = 2000               // works well with sound in question
  windrand:i = 1500               // gives swirly effect, less comb filtering
  overlap:i = 83                  // i like lots of overlaps, for a nice reverberant sound.
  dur:i = p3                      // overall duration of note
  begtime:i = p4                  // where in soundfile sndwarp starts reading
  endtime:i = p5                  // where in soundfile sndwarp stops reading
  attack:i = p6                   // attack of amplitude envelope, as percentage of total dur
  amp:i = p7                      // overall amplitude of note, with 1 being the baseline
  irelease:i = p8                 // decay of amp env, as % of total dur. the % of sustain of the note
  // is determined by 1 - (iattack + idecay).  asr envelope, simple but useful.
  begpitch:i = p9                 // beginning pitch of note, with 1 being pitch of original sample
  endpitch:i = p10                // ending pitch of note, with 1 being pitch of orignal sample
  wetbeg:i = sqrt(p11)            // initial ratio of dry (straight sndwarp output) to wet (sndwarp output
  // through my "moisturizer")
  drybeg:i = sqrt(1 - p11)
  wetattack:i = p12               // determines attack of wet/dry envelope, as per amplitude envelope above
  wetsus1:i = sqrt(p13)           // amount of wetness during initial part of sustain of asr envelope.
  drysus1:i = sqrt(1 - p13)
  wetsus2:i = sqrt(p14)           // allows for different wet/dry ratio at end of "sustain" phase. not really
  drysus2:i = sqrt(1 - p14)       // an asr envelope at all, so much as an envelope that traverses
  // between four specified points, with the rate of travel between
  // each point controlled.
  wetrelease:i = p15              // determines release of wet/dry envelope. as in the amplitude envelope,
  // the length of the sustain segment is determined by
  // 1 - (iwetattack + iwetdecay)
  wetend:i = sqrt(p16)            // amount of wetness at end of sound.
  dryend:i = sqrt(1 - p16)
  ichan1:i = sqrt(p17)            // determines the placement in the stereo field of the dry sound.
  ichan2:i = sqrt(1 - p17)
  ispeed:i = p18                  // determines speed of water noise
  ireverb:i = p19                 // controls amount of reverb per note

  // determines where in the sound to begin and end reading, and how long it takes
  // to traverse the two points
  timpnt:k = linseg:k(begtime, dur, endtime)

  // determines beginning and ending pitches for sound.
  resamp:a = linseg:a(begpitch, dur, endpitch)

  // sndwarp section that generates actual notes.  beautiful voices from a creaky old junkie geezer.
  sig:a sndwarp 0.1, timpnt, resamp, sampfun, beg, windsize, windrand, overlap, windfun, 1

  // overall amplitude envelope for sound
  env:k = linseg:k(0, dur * attack, amp, dur - (dur * (attack + irelease)), amp, dur * irelease, 0)

  // sndwarp output multiplied by amplitude envelope
  sigb:a = sig * env

  // amplitude based filtering - opens and closes bandwidth of reson filter
  voc1:a = reson(sigb, 0, env * 15000 + 500, 1)

  // ok, the sound is a little too dull, so i AM including a second reson filter
  // to try and brighten things up.
  voc2:a = reson(sigb, 5200, env * 500 + 100, 1)
  voc3:a = reson(sigb, 7500, env * 500 + 200, 1)

  voc:a = (voc1 + voc2 + voc3) * 0.333

  // for dry sound, avoc is multiplied by dry ratio envelope.
  dry:k = linseg:k(drybeg, dur * wetattack, drysus1, dur - (dur * (wetattack + wetrelease)), drysus2, dur * wetrelease, dryend)
  dryout:a = voc * dry

  achan1:a = ichan1 * dryout
  achan2:a = ichan2 * dryout

  // creates pitch vibrato for "moisturizer"
  kvib:k = linseg:k(1.5, dur, 3)  // controls amount of pitch vibrato during underwater section
  time1:k = oscili:k(0.0012 * kvib, 4, 1) // used to create pitch vibrato
  time2:k = oscili:k(0.0009 * kvib, 5, 1) // different vibrato rate
  time3:k = oscili:k(0.00087 * kvib, 6.3, 1) // different vibrato rate
  time4:k = oscili:k(0.0011 * kvib, 4.4, 1) // ditto

  // four interpolating delay taps, each modulated by different oscillator
  dummy:a delayr 0.030
  sig1:a = deltapi(time1 + 0.015)
  sig2:a = deltapi(time2 + 0.015)
  sig3:a = deltapi(time3 + 0.015)
  sig4:a = deltapi(time4 + 0.015)
  delayw voc

  // the outputs of the four delay taps are summed together.  the original signal is not
  // added in with the modulated delay outputs.  i prefer this sound - more through-zero
  // flanging, less obvious metallic resonances.  copped the idea from the old arp string
  // ensemble chorus units (think "dream weaver" by gary wright)
  avib:a = (sig1 + sig2 + sig3 + sig4)

  fenv1:k = linseg:k(300, dur * 0.5, 500, dur * 0.5, 100)
  // kfenv1        =         500
  // kq1           linseg    100, idur * .5, 10, idur * .5, 30
  kq1:k = 15 + (200 * dry)
  randamp1:k = linseg:k(300, dur, 200)
  kspeed:k = linseg:k(1, p3 * 0.4, 3, p3 * 0.6, 7)
  rand1:k = randi:k(randamp1, kspeed * 7.31 * ispeed)
  rand2:k = randi:k(randamp1, kspeed * 3.2 * ispeed)
  rand3:k = randi:k(randamp1, kspeed * 4.7 * ispeed)
  rand4:k = randi:k(randamp1, kspeed * 9 * ispeed)

  // sum of filter envelope output and outputs of low frequency noise generators.
  filtfreq1:k = fenv1 + rand1
  filtfreq2:k = fenv1 + rand2
  filtfreq3:k = fenv1 + rand3
  filtfreq4:k = fenv1 + rand4

  // four reson filters, with cutoff freq modulated by envelove generators and
  // lowpass noise.  sounds nice and watery, if done properly.
  filt1:a = reson(avib, filtfreq1, kq1, 1)
  filt2:a = reson(avib, filtfreq2, kq1, 1)
  filt3:a = reson(avib, filtfreq3, kq1, 1)
  filt4:a = reson(avib, filtfreq4, kq1, 1)

  // outputs of filters are summed together.  each filter is panned across stereo
  // field by a different amount, which vastly improves the sound.
  out1:a = (0.9 * filt1) + (0.67 * filt2) + (0.33 * filt3) + (0.1 * filt4)
  out2:a = (0.1 * filt1) + (0.33 * filt2) + (0.67 * filt3) + (0.9 * filt4)

  // filter sums are multiplied by dry ratio envelope.
  wet:k = linseg:k(wetbeg, dur * wetattack, wetsus1, dur - (dur * (wetattack + wetrelease)), wetsus2, dur * wetrelease, wetend)
  wet1:a = out1 * wet
  wet2:a = out2 * wet

  // amount of sound sent to global reverb.  have made this constant.  too many damn
  // parameters to worry about at this point.
  // ok, made it per note.  add another 1/2 hour onto my morning
  ga1 = ga1 + 0.1 * (achan1 + wet1) * ireverb
  ga2 = ga2 + 0.11 * (achan2 + wet2) * ireverb

  // outputs consist of wet and dry outputs summed together.
  outs wet1 + achan1, wet2 + achan2

endin

instr 99                          // reverb instrument. pretty standard.

  dur:i = p3

  a1:a = reverb2(ga1, 3.2, 0.5)
  a2:a = reverb2(ga2, 3.33, 0.5)

  outs a1, a2

  ga1 = 0
  ga2 = 0

endin
</CsInstruments>
<CsScore>
i 99 0 61
// inst     start     dur  ibeg-     iend-     iattack   iamp irel-     ibeg-     iend-     iwet-     iwet-     iwet-     iwet-     iwet-     iwet-     ichan1 ispeed ireverb
//               time      time           ease pitch     pitch     beg  attack    sus1 sus2 rel  end
i 1 0    7.5  .16  .223 .63 2.3 .32 1      .96   1  .53 1  1  .42 1 .9  1   1
i 1 0    7.7  .222 .15  .74 2.4 .24 .98    1.01  1  .53 1  1  .42 1 .1  .9  1
i 1 7    10   .16  .223 .32 1.6 .42 1      1.02  1  .37 1  .5 .42 1 .1  1   1
i 1 7.2  10   .222 .16  .47 1.6 .43 1.01   1.03  1  .37 1  .5 .43 1 .9  1   1
i 1 9.8  15   .16  .287 .22 1.9 .38 1.00   1.00  1  .34 1  .0 .37 1 .7  2   1
i 1 10.3 13   .16  .287 .32 1.8 .38 1.01   1.03  1  .34 1  .0 .37 1 .3  2.1 1
i 1 14   16   .222 .16  .32 2.5 .49 0.9375 0.936 1  .43 0  .3 .37 1 .5  5   1
i 1 17   10   .287 .333 .32 2.6 .49 0.9375 0.936 1  .44 0  .3 .38 1 .5  3   1
i 1 28   20   .5   .55  .42 2.7 .38 1      .9    1  .47 .3 0  .32 0 .6  4   .5
i 1 29   22   .333 .16  .33 2.8 .37 1      .9    1  .43 .3 0  .33 0 .4  2   .4
i 1 30   21   .47  .52  .36 2.8 .27 1      .85   1  .41 .3 0  .22 0 .5  4   .5
i 1 28   20   .5   .55  .32 2.7 .28 1      1.1   1  .47 .3 0  .32 0 .6  5   .3
i 1 29   22   .333 .16  .28 2.8 .27 1      1.07  1  .43 .3 0  .33 0 .4  6   .3
i 1 30   21   .47  .52  .26 2.8 .25 1      1.19  1  .41 .3 0  .22 0 .5  5   .3
i 1 37   16   .333 .16  .27 2.8 .37 1      1     .5 .25 0  0  .54 0 .6  4   .3
i 1 36   16   .16  .221 .28 2.9 .39 .9375  .936  .4 .22 0  0  .53 0 .4  3   .3
i 1 40   14   .5   .55  .29 2.8 .39 1      .94   .5 .22 0  0  .54 0 .5  1   .3
i 1 42   15   .16  .223 .37 1.8 .42 1      1     0  .11 0  0  .32 0 .47 1   1
i 1 42   15.7 .287 .333 .38 1.7 .43 1.113  1.112 0  .32 0  0  .32 0 .53 1   1
// i1 0 15 .287 .333 1
// i1 15 18 .5 .55 1.5
// i1 19 19 .01 .05 5
// i1 24 17 .287 .16 1

e
</CsScore>
</CsoundSynthesizer>
