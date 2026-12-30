<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-bjorck-moving-grey-1-modern.csd: Moving Grey, Part I
// Andreas Björck. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 9, 1, 1, 0)  // sine lo-res
Tab2@global:i = ftgen(2, 0, 512, 5, 4096, 512, 1)  // exp env
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)  // inharm wave
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)  // sine
Tab8@global:i = ftgen(8, 0, 512, 5, 256, 512, 1)  // exp env
Tab9@global:i = ftgen(9, 0, 512, 5, 1, 512, 1)  // constant value of 1
Tab10@global:i = ftgen(10, 0, 512, 7, 0, 50, 1, 50, .5, 300, .5, 112, 0)  // ADSR
Tab11@global:i = ftgen(11, 0, 16384, 10, 1)  // SINE WAVE hi-res
Tab13@global:i = ftgen(13, 0, 1024, 7, 0, 256, 1, 256, 0, 256, -1, 256, 0)  // triangle
Tab14@global:i = ftgen(14, 0, 512, 7, 1, 17, 1, 0, 0, 495)  // pulse for S&H clk osc
Tab15@global:i = ftgen(15, 0, 512, 7, 0, 512, 1, 0)  // ramp up;;;left=>right
Tab16@global:i = ftgen(16, 0, 512, 7, 1, 512, 0, 0)  // ramp down;;;right=>left
Tab17@global:i = ftgen(17, 0, 1024, 7, .5, 256, 1, 256, .5, 256, 0, 256, .5)  // triangle with offset
Tab18@global:i = ftgen(18, 0, 512, 5, 1, 512, 256)  // reverse exp env
Tab20@global:i = ftgen(20, 0, 1024, 10, 1, 0, 0, 0, .7, .7, .7, .7, .7, .7)  // approaching square

// Moving Grey Part I
// Composed by Andreas Bjorck
// for Dr. Boulanger's Csound class, Berklee College of Music, Fall 2000
// A sound landscape/space inspired by Kim Cascone's blueCube, based
// on modified versions of his instruments from that piece.

// sr        =         44100
// kr        =         44100
// ksmps     =         1

grvbsig@global:a init 0

gsig@global:a init 0

gcomb@global:a init 0

// INSTRUMENT 1 - FM instrument

instr 1
  freq:i = p4
  iamp:i = ampdb(p5)
  att:i = p6 * p3
  // idec     =         ampdb(p7)
  rel:i = p8 * p3
  sus:i = p3 - (att + rel)

  ndxa:i = p9 * p3
  ndxmax:i = p10
  ndxr:i = p11 * p3
  ndxend:i = p12

  moda:i = p13 * p3
  modl:i = p14
  modr:i = p15 * p3
  modend:i = p17
  modst:i = p16
  mods:i = p3 - (moda + modr)

  pan1:i = p18
  pantime:i = p19
  ipan2:i = p20

  rvbsnd:i = p21
  dlysnd:i = p22

  kamp:k = linseg:k(0, att, iamp, sus, iamp, rel, 0) // amplitude envelope
  ndx:k = linseg:k(0, ndxa, ndxmax, ndxr, ndxend) // envelope controlling mod index
  mod:k = expseg:k(modst, moda, modl, mods, modl, modr, modend) // envelope controling mod frequency

  fm1:a = foscil(kamp, freq, 1, mod, ndx, 11)
  fm2:a = foscil(kamp, freq * 1.003, 1.003, mod * 0.003, ndx, 11)
  fm3:a = foscil(kamp, freq * 1.002, 1.002, mod * 1.002, ndx, 11) // 7 Detuned FM oscils
  fm4:a = foscil(kamp, freq * 0.997, 0.997, mod * 0.997, ndx, 11)
  fm5:a = foscil(kamp, freq * 0.998, 0.998, mod * 0.998, ndx, 11)
  fm6:a = foscil(kamp, freq * 0.999, 0.999, mod * 0.999, ndx, 11)
  fm7:a = foscil(kamp, freq * 1.001, 1.001, mod * 1.001, ndx, 11)

  kpan:k = linseg:k(pan1, pantime, ipan2)         // pan envelope

  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)     // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)     // from C.Roads "CM Tutorial"

  afm:a = (fm1 + fm2 + fm3 + fm4 + fm5 + fm6 + fm7) * 0.5

  al:a = afm * rtl
  ar:a = afm * rtr

  outs (al / 5650)*0.339, (ar / 5650)*0.339

  grvbsig = grvbsig + (afm * rvbsnd)

  gsig = gsig + (afm * dlysnd)

endin

// INSTRUMENT 2  -  Drop/Clicking instrument
// based on an instrument by Kim Cascone

instr 2

  frq1:i = p4                                     // start frq of filter sweep
  frq2:i = p5                                     // end frq of filter sweep

  krnd:k = randi:k(1.02, 0.242)                   // generates a random frequency for the filter and adsr
  // krnd   poisson 1.42      ;poisson noise generator instead of randi
  clk:a = p3 * krnd                               // freq of filter and adsr env

  pls:a = oscil:a(7000, clk, 3)                   // generates pulse with inharmonic env from f3
  abp:a = butterbp(pls, 5000, 1100)               // filters pulse
  abp = abp * 3                                   // boosts output from filter
  anoise:a = oscil:a(abp, clk, 8)                 // gives filtered signal same waveshape as pulse
  swp:k = expon:k(frq1, p3 * 0.9, frq2)           // controls filter sweep

  filt:a = reson(anoise, swp, 20)                 // filter sweep

  filt2:a = oscil:a(filt, 1 / p3, 10)             // amp-modulates output from filter
  kpan:k = randi:k(1, 0.5)                        // random panning
  // kpan      linseg    0,p3*.5,1, p3*.3, .5    ;pan
  filt2 = filt2 * 0.03                            // scales final filter output

  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)     // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)     // from C.Roads "CM Tutorial"

  al:a = filt2 * rtl
  ar:a = filt2 * rtr

  outs (al / 5650)*0.339, (ar / 5650)*0.339

  grvbsig = grvbsig + (filt2 * 0.15)

  gcomb = gcomb + (filt2 * 0.9)

endin

// INSTRUMENT 3  -  S&H instrument
// based on an instrument by Kim Cascone

instr 3
  rtenv:k = expseg:k(p5, p3 / 2, p6, p3 / 2, p9)  // envelope changing the frq of randh and clk osc
  krt:k = rtenv                                   // this is the frq of the randh output & clk osc
  isd:i = p4                                      // p4 holds the value of the seed of randh ug
  rnenv:k = line:k(p7, p3, p8)                    // pitch env
  krn:k = randh:k(rnenv, krt, isd)                // noise input to s&h
  clk:k = oscil:k(80, krt, 14)                    // kclk clocks the s&h -- f14 is a duty cycle wave
  ksh:k = samphold:k(krn, clk)                    // S&H
  a2:a = oscil:a(300, ksh, 11)                    // SINE OSC CONTROLLED BY S&H;;;amp=600
  a3:a = oscil:a(a2, 1 / p3, 10)                  // f10=ADSR -- a3 is the output
  // kpan     oscil     1,.04,17     ;lfo pan
  kpan:k = linseg:k(1, p3 * 0.33, 0, p3 * 0.66, -1) // envelope pan

  env:k = linen:k(0.3, p3 / 3, p3, p3 / 4)        // amp env controlling output

  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)     // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)     // from C.Roads "CM Tutorial"

  a3 = a3 * env

  al:a = a3 * rtl
  ar:a = a3 * rtr

  outs (al / 5650)*0.339, (ar / 5650)*0.339

  grvbsig = grvbsig + (a3 * 0.08)
  gcomb = gcomb + (a3 * 0.9)
endin

// INSTRUMENT 4  -  noise instrument
// based on an instrument by Kim Cascone

instr 4

  freq:k = p5

  ramp:k = linseg:k(0, p3 * 0.7, p4, p3 * 0.3, 0) // amp of randi
  env1:k = linen:k(p4, 5, p3, 5)                  // freq of randi
  anoise:a = randi:a(ramp, env1)                  // noise generator
  osc:a = oscil:a(anoise, freq, 11)               // anoise fed into aosc
  kpan:k = oscil:k(1, 0.5, 1)                     // pan lfo
  kcf:k = line:k(p7, p3, p8)
  kbw:k = line:k(p8, p3, p7)
  osc2:a = reson(osc, p5, 96, 2)                  // bandpass filter

  osc = osc2 * 0.8                                // scales output

  rtl:k = sqrt(2) / 2 * cos(kpan) + sin(kpan)     // constant power panning
  rtr:k = sqrt(2) / 2 * cos(kpan) - sin(kpan)     // from C.Roads "CM Tutorial"

  al:a = osc * rtl
  ar:a = osc * rtr

  outs (al / 5650)*0.339, (ar / 5650)*0.339

  grvbsig = grvbsig + (osc * 0.033)

endin

// global reverb

instr 99

  a1:a = reverb2(grvbsig, p4, p5)
  outs (a1 / 5650)*0.339, (a1 / 5650)*0.339

  grvbsig = 0

endin

// global delay

instr 98

  a1:a = delay(gsig, p4)                          // delay=1.25
  a2:a = delay(gsig, p4 * 2)                      // delay=2.50
  outs (a1 / 5650)*0.339, (a2 / 5650)*0.339

  gsig = 0

endin

// global combdelay

instr 97

  ar1:a = comb(gcomb, p4, p5)
  ar2:a = comb(gcomb, p4, p5 / 4)
  al1:a = comb(gcomb, p4, p5 * 0.66)
  al2:a = comb(gcomb, p4, p5 / 2)

  a1:a = ar1 + (ar2 * 0.5)
  a2:a = (al1 * 0.2) + (al2 * 0.8)
  outs (a1 / 5650)*0.339, (a2 / 5650)*0.339

  gcomb = 0

endin
</CsInstruments>
<CsScore>
// Moving Grey Part I
// Composed by Andreas Bjorck
// for Dr. Boulanger's Csound class, Berklee College of Music, Fall 2000
// A sound landscape/space inspired by Kim Cascone's blueCube, based
// on modified versions of his instruments from that piece.

t 0 56

// reverb
// p1  p2   p3   p4   p5
//instr strt dur rvbtime hfdif
i 99    0    200  16      .3

// delay line
// p1  p2   p3   p4
//instr strt dur dltime
i 98    0    200  .708

// comb delay line
// p1         p2   p3   p4 p5
//instr strt dur dltime loopt
i 97    0    200  5      1

// FM instr
// inst strt  dur  freq  amp   att dec  rel      ndxa ndxl ndxr ndxrl    moda modl modr  modst  modend pan1 pantime pan2 rvbsnd dlysnd
//   1    2    3     4    5     6   7   8         9    10   11   12      13  14    15    16     17  18  19  20   21  22

i 1 0  60 50   60 .05 90 .08 .3 1.42 .3 1.33 .2 1.2  .5 1    .42  -1 10 0  0   0
i 1 0  55 100  60 .05 90 .08 .3 1.42 .3 1.33 .2 1.2  .5 1    .42  1  10 0  0   0
i 1 13 16 768  33 .05 90 .1  .3 12   .3 19   .2 9    .5 2.87 70   -1 16 1  .05 .5
i 1 30 18 1024 44 .06 90 .1  .3 42   .3 72   .2 .013 .5 12   .042 1  18 -1 .06 .3

i 1 80   .08 880 55 .05 90 .08 .3 1 .3 1 .1 1 1 1 1 -1  10 -1  .1 .40
i 1 80.5 .   840 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 -.7 10 -.7 .1 .40
i 1 81   .   800 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 -.4 16 -.4 .1 .5
i 1 81.5 .   760 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 -.1 18 -.1 .1 .3
i 1 82   .   720 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 .4  10 .4  .1 .40
i 1 82.5 .   800 <  .05 90 .08 .3 1 .3 1 .1 1 1 1 1 .7  10 .7  .1 .40
i 1 83   .   820 <  .05 90 .1  .3 1 .3 1 .1 1 1 1 1 .4  16 .4  .1 .5
i 1 83.5 .   880 40 .0  90 .1  .3 1 .3 1 .1 1 1 1 1 0   18 0   .1 .3

// clicking instr
// p1       p2 p3   p4        p5
//instr strt dur frq1  frq2
i 2     54   12  2500  2000
i 2     64   14  400   7000
i 2     76   8   4000  200
i 2     91   3   120   140
i 2     98   5   10000 5000
i 2     101  4   2000  1400
i 2     105  3   200   80
i 2     115  25  9000  100

// S&H instr
// P1  p2   p3     p4     p5    p6   p7      p8 p9
//i strt dur iseed  clk clk2 rnamp1 rnamp2 clk3
i 3 90   20  .00067 12  2    7000   2000   24  // clk2 was 20

// Noise instr
// p1     p2   p3   p4      p5
//instr strt dur envamp kfreq
i 4     50   23  300    200
i 4     77   16  250    440
i 4     86   14  280    820
i 4     94   3   280    1200
i 4     97   7   260    1000
i 4     105  40  300    80

e
</CsScore>
</CsoundSynthesizer>
