<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-liu-valencia-modern.csd: In Valencia
// Yuan Liu. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // sin
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, 90)  // sin-90
Tab3@global:i = ftgen(3, 0, 8192, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111, 0, .0909, 0, .077, 0, .0666, 0, .0588, 0, .0526)  // square
Tab5@global:i = ftgen(5, 0, 8192, 9, 1, 1, 0, 3, .111, 180, 5, .04, 0, 7, .0204, 180, 9, .01234, .11, .00826, 180, 13, .005917, 0)  // triangle
Tab8@global:i = ftgen(8, 0, 8192, 9, 1, 1, 0, 1.643, .38, 30, 2.001, .7, 0, 3.98, .5, 90)  // sin w/ detuned partials
Tab9@global:i = ftgen(9, 0, 8192, 9, 1, .6, 0, 2.311, .4, 45, 3, .8, 90, 4, 1, 135, 6, .473, 180, 7.22, .295, 270)  // irregular wave for dynamic control
Tab10@global:i = ftgen(10, 0, 8192, 7, 1, 8192, -1)  // sharper saw

// in Valencia

grvb1@global:a init 0

instr 1

  amp:i = ampdbfs(p4)
  att:i = p5
  dec:i = p6
  rel:i = p7
  sus:i = p3 - (att + dec + rel)
  clmx:i = p8                                          // making the peak of the note into a variable.
  ifn:i = p9
  bff:i = p10
  bwth:i = p11
  hff:i = p12
  rsend:i = p13                                        // reverb send
  panl:i = p14                                         // to set location of the notes.
  panr:i = p15                                         // to set location of the notes.

  aenv:k = expseg:k(0.01, att, clmx, dec, 0.3, sus, 0.4, rel, 0.01) // amp env to noise
  nois:a = randi:a(amp * aenv, 6000)

  bwenv:k = expseg:k(0.005, att, clmx, dec, 0.3, sus, 0.4, rel, 0.001) // BANDWIDTH ENV TO butterbp1&2
  filt1:a = butterbp(nois, bff * 0.66, bwth * bwenv)
  filt2:a = butterbp(filt1, bff, bwth * bwenv)
  filt3:a = butterhp(filt2, hff)
  bal:a = balance(filt3, nois)
  outs bal * panl, bal * panr
  grvb1 = grvb1 + bal * rsend
endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 2

  amp:i = ampdbfs(p4)
  att:i = p5
  dec:i = p6
  rel:i = p7
  sus:i = p3 - (att + dec + rel)
  clmx:i = p8
  ifn:i = p9
  bff:i = p10
  bwth:i = p11
  lff:i = p12
  rsend:i = p13
  panl:i = p14                                         // same as INSTR1
  panr:i = p15                                         // same as INSTR1
  note:i = cpspch(p16)

  aenv:k = expseg:k(0.005, att, clmx, dec, 0.3, sus, 0.4, rel, 0.001)
  sig1:a = oscil:a(amp * aenv, note, ifn)
  sig2:a = oscil:a(amp * aenv, note * 1.05, ifn)
  mix:a = sig1 + sig2

  fenv:k = expseg:k(0.1, att, clmx, dec, 0.4, sus, 0.5, rel, 0.1)
  filt1:a = butterbp(mix, bff, bwth * fenv)
  filt2:a = butterlp(mix, lff)                         // *kfenv
  fmix:a = filt1 + filt2
  bal:a = balance(fmix, sig1)
  outs bal * panl, bal * panr
  grvb1 = grvb1 + bal * rsend
endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 3                                                // SAME instr AS instr1. W/ DIFFER AMP & FILT ENV., ALSO IT HAS DYNAMIC LOCATION.

  amp:i = ampdbfs(p4)
  att:i = p5
  dec:i = p6
  sus:i = p7
  dec2:i = p8
  ris:i = p9
  rel:i = p3 - (att + dec + sus + dec2 + ris)
  clmx:i = p10
  ifn:i = p11
  bff:i = p12
  bwth:i = p13
  hff:i = p14
  rsend:i = p15

  aenv:k = expseg:k(0.01, att, 0.2, dec, 0.02, sus, clmx, dec2, 0.01, ris, 0.4, rel, 0.001)
  nois:a = randi:a(amp * aenv, 6000)

  bwenv:k = expseg:k(0.005, att, 0.02, dec, 0.008, sus, clmx, dec2, 0.005, ris, 0.4, rel, 0.001)
  filt1:a = butterbp(nois, bff * 0.66, bwth * bwenv)
  filt2:a = butterbp(filt1, bff, bwth * bwenv)
  filt3:a = butterhp(filt2, hff)
  bal:a = balance(filt3, nois)
  panl:k = expseg:k(0.0001, att, 0.005, dec, 0.0001, sus, clmx, dec2, 0.005, ris, 0.3, rel, 1)
  panr:k = 1 - panl
  outs bal * panl, bal * panr
  grvb1 = grvb1 + bal * rsend

endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 4                                                // SAME instr AS instr2, W/ DIFFER AMP & FILT ENV. THE DYNAMIC CURVE OF ITS LOCATION
  // HAS THE OPPOSIT MOVEMENTS OF instr1&3, SO THE THEY CROSS EACH OTHER IN THE STEREO FIELD.
  amp:i = ampdbfs(p4)
  att:i = p5
  dec:i = p6
  sus:i = p7
  dec2:i = p8
  ris:i = p9
  rel:i = p3 - (att + dec + sus + dec2 + ris)
  clmx:i = p10
  note:i = cpspch(p11)
  ifn:i = p12
  bff:i = p13
  bwth:i = p14
  lff:i = p15
  rsend:i = p16

  aenv:k = expseg:k(0.01, att, 0.2, dec, 0.02, sus, clmx, dec2, 0.01, ris, 1, rel, 0.001)
  sig1:a = oscil:a(amp * aenv, note, ifn)
  sig2:a = oscil:a(amp * aenv, note * 0.999, ifn)
  mix:a = sig1 + sig2

  fenv:k = expseg:k(0.001, att, 0.02, dec, 0.002, sus, clmx, dec2, 0.001, ris, 0.01, rel, 0.001)
  filt1:a = butterbp(mix, bff * fenv, bwth)
  filt2:a = butterlp(mix, lff * fenv)
  fmix:a = filt1 + filt2
  bal:a = balance(fmix, sig1)
  panr:k = expseg:k(0.0001, att, 0.002, dec, 0.0001, sus, clmx, dec2, 0.0055, ris, 0.25, rel, 1)
  panl:k = 1 - panr
  outs bal * panl, bal * panr
  grvb1 = grvb1 + bal * rsend

endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 5

  amp:i = ampdbfs(p4)
  note:i = cpspch(p5)
  ifn:i = p6
  att:i = p7
  dec:i = p8
  rel:i = p9
  sus:i = p3 - (att + dec + rel)
  bff:i = p10
  bwth:i = p11
  cps:i = p12
  rsend:i = p13
  panl:i = p14
  panr:i = p15

  penv:k = oscil:k(2, 0.5, 1)
  // LFO, modulating the pitch of pluck.
  aenv:k = linen:k(1, att, p3, rel)
  // amp env.
  sig1:a = pluck(amp * aenv, note + penv, cps, ifn, 4, 1, 3000)
  sig2:a = pluck(amp * aenv, note * 0.95 + penv, cps, ifn, 4, 1, 3000)
  sig3:a = pluck(amp * aenv, note * 0.99 + penv, cps, ifn, 4, 1, 3000)
  sig4:a = pluck(amp * aenv, note * 1.011 + penv, cps, ifn, 4, 1, 3000)
  mix:a = sig1 + sig2 + sig3 + sig4

  bfenv:k = expseg:k(0.1, att, 1, dec, 0.9, sus, 0.8, rel, 0.1)
  bfilt:a = butterbp(mix, bff * bfenv, bwth)
  bal:a = balance(bfilt, sig1)
  outs bal * panl, bal * panr
  grvb1 = grvb1 + bal * rsend
endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 6

  amp:i = ampdbfs(p4)
  frq:i = p5
  ifn:i = p6
  att:i = p7
  sus:i = p8
  rel:i = p3 - att + sus
  bff:i = p9
  bwth:i = p10
  hff:i = p11
  iphs:i = p12
  ndpth:i = p13
  rsend:i = p14

  nois:k = randh:k(ndpth, 12)                          // low freq noise
  sig2:a = buzz(0.8, 2, 12, ifn, iphs)                 // audio signal, buzz wave, amp set to .8 * at destination.
  aenv:k = expseg:k(0.01, att, 1, sus, 1, rel, 0.001)  // amp env
  sig1:a = buzz(amp * aenv, frq * sig2, 64, 1)         // buzz wave

  bwenv:k = expon:k(1, p3, 0.001)                      // bandpass bandwidth env.
  bfilt:a = butterbp(sig1, bff * nois, bwth * bwenv)   // BANDPASS,CENTERFREQ CONTROLED BY randh(knois.)
  hfilt:a = butterhp(bfilt, hff)                       // highpass cutoff at 1500Hz
  bal:a = balance(hfilt, sig1)
  panl:k = oscil:k(0.5, 3 / p3, 1)                     // stereo pan
  panr:k = 1 - panl
  outs bal * panl, bal * panr * 0.6
  grvb1 = grvb1 + bal * rsend
endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
instr 99

  rvbtime:i = p4
  dfs:i = p5

  sig:a = reverb2(grvb1, rvbtime, dfs)
  outs sig, sig
  grvb1 = 0

endin

// kkkkkkkkkkkkkkkkkkkkkkkkkkkk----end of orcestra----kkkkkkkkkkkkkkkkkkkkkkkkkk
</CsInstruments>
<CsScore>
// f4 0 8192 10 1 .5 .333 .25 .2 .166 .143 .125 .111 .1 .0909 .0833 .077 .071 .0666 .0625 .0588 .055 .0526 .05 ;saw
// f6 0 8192 9 .5 1 0 ;half of a sin
// f7 0 8192 10 1 .2 0 .06 0 .4 ;quasi square

i 99 0 180 7 .5

// i1                      amp       a         d         r         clmx fn        bff       bwth hff       rsend     L         R
// i2                      amp       a         d         r         clmx fn        bff       bwth lff       rsend     L         R         note
i 1 0 28.1 -35.5 28 .05 .05 .8 1  1900 800 1000 .1  .6 .4
i 2 0 28.1 -40.5 28 .05 .05 .8 10 1125 500 125  .12 .9 .1 7.05

i 1 30   1 -35.5 .82 .05 .1 .3 1  1900 800  1000 .1  .7 .3
i 2 30   1 -40.5 .82 .04 .1 .3 10 1125 500  125  .12 .7 .3 7.05
i 1 31.3 1 -35.5 .04 .4  .4 1  1  1900 1000 1000 .1  .4 .6
i 2 31.3 1 -35.5 .04 .4  .4 1  10 1125 125  125  .12 .4 .6 7.05

i 1 32 3 -27.5 1.5 .5 .5 .8 1  1900 800 1000 .01  .99 .01
i 2 32 3 -32.5 1.5 .5 .5 .8 10 1125 500 125  .012 .9  .1  7.05

i 1 36     .5 -27.5 .05 .03 .1  .6  1  1900 800 1000 .04 .6 .4
i 2 36     .5 -32.5 .05 .03 .1  .6  10 1125 500 125  .04 .6 .4 7.05
i 1 36.77  .1 -29.5 .01 .02 .05 .75 1  1900 800 1000 .05 .3 .7
i 2 36.77  .1 -34.5 .01 .02 .05 .75 10 1125 500 125  .05 .3 .7 7.05
i 1 36.773 5  -25.5 .4  .05 .5  .9  1  1900 800 1000 .06 .8 .2
i 2 36.773 5  -30.5 .4  .05 .5  .9  10 1125 500 125  .06 .8 .2 7.05

i 1 39   .2 -28.5 .01 .05 .1 .6 1  1900 800 1000 .05  .8 .2
i 2 39   .2 -33.5 .01 .05 .1 .6 10 1125 500 125  .05  .8 .2 7.05
i 1 39.3 1  -25.5 .04 .1  .7 .8 1  1900 800 1000 .01  .2 .8
i 2 39.3 1  -30.5 .04 .1  .7 .8 10 1125 500 125  .012 .2 .8 7.05

i 1 41   1  -30.5 .01 .05 .5 .5 1  1900 800 1000 .1  .99 .01
i 2 41   1  -35.5 .01 .05 .5 .5 10 1125 500 125  .12 .99 .01 7.05
i 1 41.1 1  -28.5 .01 .05 .5 .6 1  1900 800 1000 .07 .2  .8
i 2 41.1 1  -33.5 .01 .05 .5 .6 10 1125 500 125  .07 .2  .8  7.05
i 1 41.2 1  -25.5 .01 .05 .5 .9 1  1900 800 1000 .05 .7  .3
i 2 41.2 1  -30.5 .01 .05 .5 .9 10 1125 500 125  .05 .7  .3  7.05
i 1 41.3 .3 -20.5 .01 .05 .1 1  1  1900 800 1000 .1  1   1
i 2 41.3 .3 -25.5 .01 .05 .1 1  10 1125 500 125  .1  .1  .9  7.05

i 1 43 4 -35.5 .07 .05 3 1.5 1  1900 800 250 .01  .2  .8
i 2 43 4 -40.5 .07 .05 3 1.5 10 1125 500 125 .012 .28 .72 7.05

i 1 44    1  -30.5 .01 .05 .5 .5 1  1900 800 250 .1  .99 .01
i 2 44    1  -35.5 .01 .05 .5 .5 10 1125 500 125 .12 .99 .01 7.05
i 1 44.09 1  -28.5 .01 .05 .5 .6 1  1900 800 250 .07 .2  .8
i 2 44.09 1  -33.5 .01 .05 .5 .6 10 1125 500 125 .07 .2  .8  7.05
i 1 44.18 1  -25.5 .01 .05 .5 .9 1  1900 800 250 .05 .7  .3
i 2 44.18 1  -30.5 .01 .05 .5 .9 10 1125 500 125 .05 .7  .3  7.05
i 1 44.27 1  -23.5 .01 .05 .1 1  1  1900 800 250 .1  1   1
i 2 44.27 1  -28.5 .01 .05 .1 1  10 1125 500 125 .1  .1  .9  7.05
i 1 44.36 .5 -19.5 .01 .05 .1 1  1  1900 800 250 .1  1   1
i 2 44.36 .5 -30.5 .01 .05 .1 1  10 1125 500 125 .1  .1  .9  7.05

i 1 45.3  .2 -30.5 .04 .05 .08 .9 10 1125 500 125 .012 .3 .8
i 2 45.3  .2 -30.5 .04 .05 .08 .9 10 1125 500 125 .012 .3 .8 7.05
i 1 45.42 .2 -23.5 .04 .05 .08 1  1  1900 800 250 .1   .3 .8
i 2 45.42 .2 -25.5 .04 .05 .08 1  10 1125 500 125 .12  .3 .8 7.05

i 1 48    1  -35.5 .01 .05 .5 .6  1  1900 800 250 .1  .99 .01
i 2 48    1  -38.5 .01 .05 .5 .6  10 1125 500 125 .12 .99 .01 7.05
i 1 48.08 1  -30.5 .01 .05 .5 .7  1  1900 800 250 .07 .01 .99
i 2 48.08 1  -33.5 .01 .05 .5 .7  10 1125 500 125 .07 .01 .99 7.05
i 1 48.16 1  -25.5 .01 .05 .5 1   1  1900 800 250 .05 .9  .1
i 2 48.16 1  -30.5 .01 .05 .5 1   10 1125 500 125 .05 .9  .1  7.05
i 1 48.24 .3 -27.5 .01 .05 .1 1.2 1  1900 800 250 .1  1   1
i 2 48.24 .3 -30.5 .01 .05 .1 1.2 10 1125 500 125 .1  .1  .9  7.05
i 1 48.32 1  -25.5 .01 .05 .5 .8  1  1900 800 250 .07 .55 .45
i 2 48.32 1  -28.5 .01 .05 .5 .8  10 1125 500 125 .07 .45 .55 7.05
i 1 48.4  1  -21.5 .01 .05 .5 1   1  1900 800 250 .01 .9  .1
i 2 48.4  1  -24.5 .01 .05 .5 1   10 1125 500 125 .01 .99 .01 7.05
i 1 48.46 4  -17.5 .01 .05 .1 1.2 1  1900 800 250 .02 1   1
i 2 48.46 4  -22.5 .01 .05 .1 1.2 10 2125 500 125 .02 .1  .9  7.05

//1 2  3  4amp  5a  6d  7s    8dec2 9ri   10clmx 11fn 12bff 13bwth 14hff 15rsend
i 3 53 20 -33.5 .07 .05 5     3     1     1.5    1    1900  800    50    .02
i 3 53 20 -34.5 .07 .05 5.055 3     1.055 1.5    1    1890  700    50    .08
i 3 53 20 -35.5 .07 .05 5.105 3     1.105 1.5    1    1880  600    50    .1
i 3 53 20 -36.5 .07 .05 5.155 3     1.155 1.5    1    1870  500    50    .13

i 3 62 10 -33.5 .07 .05 5 3 0 1.5 1 1900 800 50 .13

//1 2     3  4amp  5a  6d  7s   8dec2 9ri  10clmx 11note 12fn 13bff 14bwth 15lff 16rsend
i 4 53    20 -27.5 .07 .05 5    3     .9   1.6    5.07   10   1000  1250   1000  .12
i 4 53.05 20 -29.5 .07 .05 5.05 3     .905 1.2    6.03   10   1000  1250   1000  .105
i 4 53    20 -30.5 .07 .05 5.1  3     .91  1.6    6.09   10   1000  1250   1000  .105
i 4 53.04 20 -31.5 .07 .05 5.15 3     .915 1.2    7.02   9    1000  1250   1000  .12

i 2 68   1 -40.5 .06 .1  .5  1 10 2111 100 500 .1 .6  .4  7.09
i 2 68.5 1 -39.5 .05 .1  .5  1 10 1222 100 500 .1 .3  .7  7.07
i 2 68.7 1 -38.5 .03 .1  .5  1 10 1333 100 500 .1 .4  .6  7.06
i 2 68.8 5 -37.5 .3  .04 .05 1 10 444  100 500 .1 .45 .55 6.1

i 4 70.8  10 -27.5 .07 .05 5    3 0 1.6 6.11 10 2111 1250 1000 .12
i 4 70.85 10 -29.5 .07 .05 5.05 3 0 1.2 7    10 1222 1500 1000 .105
i 4 70.8  10 -30.5 .07 .05 5.1  3 0 1.6 7.02 10 1333 1000 1000 .105
i 4 70.84 10 -31.5 .07 .05 5.15 3 0 1.2 7.03 9  444  2000 1000 .12

i 2 79    1 -40.5 .04 .1 .5 1 10 2111 100 500 .1 .6  .4  7.1
i 2 79.08 1 -37.5 .03 .1 .5 1 10 1222 100 500 .1 .3  .7  7.07
i 2 79.16 1 -33.5 .02 .1 .5 1 10 1333 100 500 .1 .4  .6  7.09
i 2 79.24 1 -35.5 .01 .4 .5 1 10 444  100 500 .1 .45 .55 7.08

i 2 79.32 1.5 -37.5 .05 .04 .05 1 10 444 100 500 .1 .01 .99 7.11

i 4 81    4 -26.5 .07 .05 1.07 3 0 1 6.11 10 750  1000 750  .12
i 4 81.05 4 -28.5 .07 .05 1.05 3 0 1 7    10 1250 1000 1250 .105
i 4 81    4 -29.5 .07 .05 1.1  3 0 1 7.02 10 2333 1000 2333 .105
i 4 81.04 4 -30.5 .07 .05 1.15 3 0 1 7.03 9  1444 2000 1444 .12

i 3 81 4 -40.5 .07 .05 5 3 0 1.5 1 1900 800 50 .13

i 2 84    1 -40.5 .04 .1 .5 1 10 2111 100 500 .1 .6 .4 7.1
i 2 84.08 1 -37.5 .03 .1 .5 1 10 1222 100 500 .1 .3 .7 7.07
i 2 84.16 1 -33.5 .02 .1 .5 1 10 1333 100 500 .1 .4 .6 7.09

i 2 84.24 .5 -35.5 .005 .1 .2 1 10 444 100 500 .01 .99 .01 7.08
i 2 84.28 .5 -33.5 .005 .1 .2 1 10 444 100 500 .1  .01 .99 7.08
i 2 84.32 .5 -32.5 .005 .1 .2 1 10 444 100 500 .1  .45 .55 7.08
i 2 84.36 .5 -31.5 .005 .1 .2 1 10 444 100 500 .01 .8  .2  7.08
i 2 84.40 .5 -30.5 .005 .1 .2 1 10 444 100 500 .1  .3  .7  7.08
i 2 84.44 .5 -29.5 .005 .1 .2 1 10 444 100 500 .01 .45 .55 7.08
i 2 84.48 .5 -28.5 .005 .1 .2 1 10 444 100 500 .01 .27 .63 7.08
i 2 84.52 .5 -27.5 .005 .1 .2 1 10 444 100 500 .1  .01 .99 7.08
i 2 84.56 .5 -26.5 .005 .1 .2 1 10 444 100 500 .01 .7  .3  7.08
i 2 84.6  .5 -25.5 .005 .1 .2 1 10 444 100 500 .1  .1  .9  7.08

i 3 85 20 -40.5 .07 .05 5     3 1     1.5 1 1900 800 50 .02
i 3 85 20 -40.5 .07 .05 5.055 3 1.055 1.5 1 1890 700 50 .08
i 3 85 20 -40.5 .07 .05 5.105 3 1.105 1.5 1 1880 600 50 .1
i 3 85 20 -40.5 .07 .05 5.155 3 1.155 1.5 1 1870 500 50 .13

i 4 85    20 -22.5 .07 .05 5    3 .9   1 5.07 10 250  125  250  .12
i 4 85.05 20 -25.5 .07 .05 5.05 3 .905 1 6.03 10 1000 1500 1000 .105
i 4 85    20 -26.5 .07 .05 5.1  3 .91  1 6.09 10 1125 1000 1125 .105
i 4 85.04 20 -28.5 .07 .05 5.15 3 .915 1 7.02 9  1250 3000 1250 .12

i 3 95   4 -43.5 .07 .05 5 3 0 1 1 6900  800 2000 .2
i 3 96   5 -43.5 .07 .05 5 3 0 1 1 8000  800 2000 .2
i 3 96.5 6 -43.5 .07 .05 5 3 0 1 1 10000 750 2000 .2
i 3 97   7 -43.5 .07 .05 5 3 0 1 1 12000 700 2000 .2
i 3 97.3 8 -43.5 .07 .05 5 3 0 1 1 14000 650 2000 .2

i 3 100 4 -40.5 .07 .05 5 3 0 1.5 1 3900 800 1000 .13

i 3 104 20 -40.5 .07 .05 5     3 1     1.5 1 250  800 50 .02
i 3 104 20 -40.5 .07 .05 5.055 3 1.055 1.5 1 1890 700 50 .08
i 3 104 20 -40.5 .07 .05 5.105 3 1.105 1.5 1 3000 600 50 .1
i 3 104 20 -40.5 .07 .05 5.155 3 1.155 1.5 1 6000 500 50 .13

i 3 110    4  -40.5 .07 .05 5 3 0 1 1 3000  800 1000 .13
i 3 111    4  -37.5 .07 .05 5 3 0 1 1 4500  800 1000 .13
i 3 111.5  4  -34.5 .07 .05 5 3 0 1 1 6000  800 1000 .13
i 3 113    4  -32.5 .07 .05 5 3 0 1 1 7000  800 1000 .13
i 3 114    4  -30.5 .07 .05 5 3 0 1 1 9600  800 1000 .13
i 3 114.5  4  -28.5 .07 .05 5 3 0 1 1 3200  800 1000 .13
i 3 115    4  -26.5 .07 .05 5 3 0 1 1 10000 800 1000 .13
i 3 115.95 4  -25.5 .07 .05 5 3 0 1 1 9600  800 1000 .13
i 3 116    4  -23.5 .07 .05 5 3 0 1 1 12000 800 1000 .13
i 3 117.1  4  -22.5 .07 .05 5 3 0 1 1 14000 800 1000 .13
i 3 118.2  4  -21.5 .07 .05 5 3 0 1 1 16000 800 1000 .13
i 3 119.4  10 -17.5 1   1   5 1 1 1 1 19000 800 1000 .1

i 3 125   4 -43.5 .07 .05 5 3 0 1 1 6900  800 2000 .2
i 3 125   5 -43.5 .07 .05 5 3 0 1 1 8000  800 2000 .2
i 3 125.5 6 -43.5 .07 .05 5 3 0 1 1 10000 750 2000 .2
i 3 126   7 -43.5 .07 .05 5 3 0 1 1 12000 700 2000 .2
i 3 126.3 8 -43.5 .07 .05 5 3 0 1 1 14000 650 2000 .2

i 3 130   4  -43.5 .7 .05 5 3 0 1 1 20000 800 2000 .2
i 3 131   4  -43.5 .5 .05 5 3 0 1 1 10000 800 2000 .2
i 3 131.7 4  -43.5 .1 .05 5 3 0 1 1 5000  800 2000 .2
i 3 132.4 4  -43.5 .3 .05 5 3 0 1 1 2500  800 2000 .2
i 3 132.9 10 -18.5 3  1   2 1 2 1 1 125   500 50   .1

i 3 140    4 -43.5 .07 .05 5 3 0 1 1 15000 800 2000 .2
i 3 140.05 4 -43.5 .05 .05 5 3 0 1 1 12000 800 2000 .2
i 3 140.1  4 -43.5 .01 .05 5 3 0 1 1 10000 800 2000 .2

i 3 138   10 -25.5 3 1 2 1 2 1 1 250 500 50 .12
i 3 138.5 10 -18.5 1 1 2 1 2 1 1 80  500 20 .05

i 3 145 20 -18.5 7 1 2 1 2 1 1 125 500 50 .1

i 3 155    4 -43.5 .7 .05 5 3 0 1 1 6000  800 2000 .2
i 3 155.2  4 -42.5 .5 .05 5 3 0 1 1 8000  800 2000 .2
i 3 155.27 4 -41.5 .1 .05 5 3 0 1 1 10000 800 2000 .2
i 3 155.32 4 -40.5 .3 .05 5 3 0 1 1 12500 800 2000 .2
i 3 155.36 4 -39.5 .7 .05 5 3 0 1 1 15000 800 2000 .2
i 3 155.4  4 -35.5 .5 .05 5 3 0 1 1 20000 800 2000 .2

i 3 158 2 -18.5 .5 .1 .2 .1 .2 1 1 3500 1000 50 .1

//                         amp       note fn        a         d         r         bff       bwth cps       rsend     L    R
i 5 110 29 -45.5 6 1 .008 1 3 1000 250 80 .5 0 1

i 5 110.005 29 -45.5 6.009 2 .009 1 3 1125 250 80 .5 1 0

i 5 130 30 -48.5 6 2 .008 1 3 1000 250 80 .5 1 0

i 5 130.005 30 -48.5 6.008 1 .009 1 3 1125 250 80 .5 0 1

i 4 110    50 -40.5 7 5 5    3 .9   1.6 5.07 10 1000 1250 1000 .12
i 4 110.05 50 -40.5 7 5 5.05 3 .905 1.2 6.03 10 1000 1250 1000 .15
i 4 110    50 -40.5 7 5 5.1  3 .91  1.6 5.09 10 1000 1250 1000 .15
i 4 110.04 50 -40.5 7 5 5.15 3 .915 1.2 6.02 9  1000 1250 1000 .12

i 4 139    5 -30.5 .07 .07 .4 3 0 1.6 6.02 10 750 1250 250 .12
i 4 139.05 5 -33.5 .07 .07 .4 3 0 1.2 6.07 10 750 1500 250 .105
i 4 139    5 -35.5 .07 .07 .4 3 0 1.6 6.08 10 750 1000 250 .105
i 4 139.04 5 -37.5 .07 .07 .4 3 0 1.2 6.11 5  750 2000 250 .12

i 4 141.5  6 -26.5 .07 .05 1    3 0.05 1 6.05 10 750 900  250 .01
i 4 141.54 6 -30.5 .07 .05 1.05 3 0.05 1 6.07 10 750 1000 250 .01
i 4 141.5  6 -32.5 .07 .05 1.1  3 0.05 1 6.08 3  750 750  250 .01
i 4 141.54 6 -33.5 .07 .05 1.15 3 0.05 1 7    5  750 500  250 .01

i 4 143.5  10 -23.5 .07 .05 3    3 0.05 1 6.05 10 500 250 250 .01
i 4 143.54 10 -26.5 .07 .05 3.05 3 0.05 1 6.07 10 500 500 250 .01
i 4 143.5  10 -29.5 .07 .05 3.1  3 0.05 1 6.08 10 505 500 250 .01
i 4 143.54 10 -32.5 .07 .05 3.15 3 0.05 1 7    5  750 200 250 .01

i 4 151    8.3 -17.5 .07 .05 8    3 0 1 5.11 10 1000  800  250 .01
i 4 151.04 8.3 -20.5 .07 .05 8.05 3 0 1 7    10 3000  1000 250 .01
i 4 151    8.3 -23.5 .07 .05 8.1  3 0 1 7.02 10 6000  1000 250 .01
i 4 151.04 8.3 -26.5 .07 .05 8.15 3 0 1 7.03 9  14000 2000 250 .01

i 6 160    11 -30.5 220 8 1 4 16000 800 1500 .9 .8 .09
i 6 160.05 11 -40.5 220 9 1 4 12000 100 1500 .7 .8 .1
i 6 160.1  11 -42.5 220 9 1 4 10000 50  1500 .9 1  .1
e
</CsScore>
</CsoundSynthesizer>
