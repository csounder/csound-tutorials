<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-mid-modern.csd: Drums and a Melody
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .004)  // AMP ENVELOPES
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00012)  // WAVEFORMS
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)
Tab11@global:i = ftgen(11, 0, 4096, 10, 1)  // GEN10 SINE WAVE
Tab12@global:i = ftgen(12, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab19@global:i = ftgen(19, 0, 1024, -8, .1, 512, .9, 512, .1)

// mid.orc

// drum
instr 101
  // initialization
  i1:i = 1 / p3               // once per duration - for envelopes
  i2:i = cpspch(p5)           // convert oct. point PCH-class notation to Hz
  i3:i = p4 / 2               // these three assignments balance the three
  i4:i = p4 / 6               // branches of the drum instrument
  i5:i = p4 / 2.5

  // branch 1 - noise
  a1:a = oscili:a(i3, i1, 2)  // generate steep exponential envelope
  a1 = randi:a(a1, p6)        // generate band of noise with freq. given by p6
  a1 = oscili:a(a1, 500, 4)   // use noise band for amp input - ring mod.

  // branch 2 - inharm
  a2:a = oscili:a(i4, i1, 2)  // steep envelope with lower amplitude than a1
  a2 = oscili:a(a2, i2 * 0.1, 3) // generate inharmonic partials - 1,1.6,2.2,2.3

  // branch 3 - fund
  a3:a = oscili:a(i5, i1, 1)  // decay of f1 is less steep than f2
  a3 = oscili:a(a3, i2, 4)    // generates fundamental tone

  // global envelope to prevent clicking
  a4:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  outall a4 * (a1 + a2 + a3)
endin

instr 113
  // p3=linendur,p4=amp,p5=freq,p6=waveshape(function),p7attack,p8=release
  a1:a = oscil:a(p4, p5, p6)
  a4:a = linen:a(a1, p7, p3, p8)
  outall a4
endin

instr 130
  dur:i = p3
  amp:i = p4
  frq:i = p5
  atk:i = p6
  rel:i = p7
  cut1:i = p8
  cut2:i = p9
  env:k = linen:k(amp, atk, dur, rel)
  cut:k = expon:k(cut1, dur, cut2)
  anoise:a = rand:a(frq)
  filt2:a = tone(anoise, cut)
  filt1:a = tone(filt2, cut)
  outall filt1 * env
endin

instr 135
  dur:i = p3
  amp:i = p4
  frq:i = p5
  atk:i = p6
  rel:i = p7
  rat1:i = p8
  rat2:i = p9
  msdel:i = p10
  env:k = expseg:k(0.001, atk, amp, dur / 8, amp * 0.3, dur - (atk + rel + dur / 8), amp * 0.7, rel, 0.01)
  rate:k = line:k(rat1, dur, rat2)
  alfo:a = oscil:a(msdel, rate / dur, 19)
  anoise:a = rand:a(frq)
  del4:a = vdelay(anoise, alfo, msdel)
  del3:a = vdelay(del4, alfo, msdel)
  del2:a = vdelay(del3, alfo, msdel)
  del1:a = vdelay(del2, alfo, msdel)
  del0:a = vdelay(del1, alfo, msdel)
  mix:a = del0 + del1 + del2 + del3 + del4
  outall env * mix
endin
</CsInstruments>
<CsScore>
// 113 BASS F12
//INS STRT DUR AMP   FRQ    FN ATK  REL
i 113 2    .25 .0946 65.406 12 .001 1
i 113 4    .25 .0946 65.406 12 .001 1
i 113 6    .25 .0946 65.406 12 .001 1
i 113 10   1   .0946 65.406 12 .001 1

// MELODY F11 -SINE WAVE
=============================================================
// 113
//    ST    DUR AMP  FREQUENCY FN ATK REL
i 113 3     0.1 .189 523.252   11 .11 1
i 113 3.125 0.1 .189 523.252   11 .11 1
i 113 3.25  0.1 .189 523.252   11 .11 1
i 113 3.75  0.1 .189 523.252   11 .11 1

i 113 5     0.1 .189 523.252 11 .11 1
i 113 5.125 0.1 .189 523.252 11 .11 1
i 113 5.25  0.1 .189 523.252 11 .11 1
i 113 5.75  0.1 .189 523.252 11 .11 1
i 113 6     0.1 .189 523.252 11 .11 1
i 113 6.125 0.1 .189 587.330 11 .11 1  // d6
i 113 6.25  0.1 .189 622.254 11 .11 1  // eb6
i 113 6.75  0.1 .189 698.456 11 .11 1  // f6

i 113 10 1 .237 16.352  11 .11 1
i 113 10 1 .237 65.406  11 .11 1
i 113 10 1 .142 523.252 11 .11 1
i 113 10 1 .142 622.254 11 .11 1
i 113 10 1 .142 987.767 11 .11 1  // c7

// 135
//INS STRT DUR AMP FRQ   ATK REL RAT1 RAT2 MSDEL
i 135 4    3   .25 .0946 .1  2   .01  1    5
i 135 4.01 3   .25 .189  .1  2   .01  1    5

// I101 BASS DRUM
//    ST    DURN AMP  FREQ CPS(NOISE)
i 101 0     0.2  .189 5000 400
i 101 0.375 0.2  .189 5000 400
i 101 0.625 0.2  .189 5000 400
i 101 0.75  0.2  .189 5000 400
i 101 1     0.2  .189 5000 400
i 101 1.375 0.2  .189 5000 400
i 101 1.625 0.2  .189 5000 400
i 101 1.75  0.2  .189 5000 400
i 101 2     0.2  .189 5000 400
i 101 2.375 0.2  .189 5000 400
i 101 2.625 0.2  .189 5000 400
i 101 2.75  0.2  .189 5000 400
i 101 3     0.2  .189 5000 400
i 101 3.375 0.2  .189 5000 400
i 101 3.625 0.2  .189 5000 400
i 101 3.75  0.2  .189 5000 400
i 101 4     0.2  .189 5000 400
i 101 4.375 0.2  .189 5000 400
i 101 4.625 0.2  .189 5000 400
i 101 4.75  0.2  .189 5000 400

i 101 5     0.2 .189 5000  400
i 101 5.375 0.2 .189 5000  400
i 101 5.625 0.2 .189 5000  400
i 101 5.75  0.2 .189 5000  400
i 101 5     0.2 .189 5000  400
i 101 5.375 0.2 .189 5000  400
i 101 5.625 0.2 .189 5000  400
i 101 5.75  0.2 .189 5000  400
i 101 6     0.2 .189 5000  400
i 101 6.375 0.2 .189 5000  400
i 101 6.625 0.2 .189 5000  400
i 101 6.75  0.2 .189 5000  400
i 101 7     0.2 .189 5000  400
i 101 7.375 0.2 .189 5000  400
i 101 7.625 0.2 .189 5000  400
i 101 7.75  0.2 .189 5000  400
i 101 8     0.2 .662 20000 100
i 101 8.375 0.2 .662 20000 100
i 101 8.625 0.2 .662 20000 100
i 101 8.75  0.2 .662 20000 100

i 101 9     0.2 .662 20000 100
i 101 9.125 0.2 .662 20000 100
i 101 9.25  0.2 .71  20000 400
i 101 9.375 0.2 .757 20000 100
i 101 9.5   0.2 .804 20000 400
i 101 9.625 0.2 .851 20000 100
i 101 9.75  0.2 .899 20000 400
i 101 9.875 0.2 .946 20000 100

=================================================
// I130 NOISE FOR SNARE
//INS ST  DUR AMP FRQ  ATK  REL CUT1 CUT2
i 130 0.5 0.2 1   .189 .001 .01 5000 40
i 130 1   0.2 1   .189 .001 .1  5000 40
i 130 1.5 0.2 1   .189 .001 .01 5000 40
i 130 2   0.2 1   .189 .001 .1  5000 40
i 130 2.5 0.2 1   .189 .001 .01 5000 40
i 130 3   0.2 1   .189 .001 .1  5000 40
i 130 3.5 0.2 1   .189 .001 .01 5000 40
i 130 4   0.2 1   .189 .001 .1  5000 40

i 130 5.5 0.2 1 .189 .001 .01 5000 40
i 130 6   0.2 1 .189 .001 .1  5000 40
i 130 6.5 0.2 1 .189 .001 .01 5000 40
i 130 7   0.2 1 .189 .001 .1  5000 40
i 130 7.5 0.2 1 .189 .001 .01 5000 40

i 130 8    0.2 1 .189 .001 .1  5000 40
i 130 8.25 0.2 1 .189 .001 .1  5000 40
i 130 8.5  0.2 1 .189 .001 .01 5000 40
i 130 8.75 0.2 1 .189 .001 .01 5000 40

i 130 10 3 1 .284 .001 3 5000 40

=================================================
// I101 HH(CPS DIFFERNT TO BASS DRUM)
//    ST    DURN AMP  FREQ CPS(NOISE)
i 101 4     0.2  .189 5000 50000
i 101 4.125 0.2  .189 5000 80000
i 101 4.25  0.2  .189 5000 50000
i 101 4.375 0.2  .189 5000 80000
i 101 4.5   0.2  .189 5000 50000
i 101 4.625 0.2  .189 5000 80000
i 101 4.75  0.2  .189 5000 50000
i 101 4.875 0.2  .189 5000 80000
i 101 5     0.2  .189 5000 50000
i 101 5.125 0.2  .189 5000 80000
i 101 5.25  0.2  .189 5000 50000
i 101 5.375 0.2  .189 5000 80000
i 101 5.5   0.2  .189 5000 50000
i 101 5.625 0.2  .189 5000 80000
i 101 5.75  0.2  .189 5000 50000
i 101 5.875 0.2  .189 5000 80000
i 101 6     0.2  .189 5000 50000
i 101 6.125 0.2  .189 5000 80000
i 101 6.25  0.2  .189 5000 50000
i 101 6.375 0.2  .189 5000 80000
i 101 6.5   0.2  .189 5000 50000
i 101 6.625 0.2  .189 5000 80000
i 101 6.75  0.2  .189 5000 50000
i 101 6.875 0.2  .189 5000 80000

i 101 7     0.2 .189 5000 50000
i 101 7.125 0.2 .189 5000 80000
i 101 7.25  0.2 .189 5000 50000
i 101 7.375 0.2 .189 5000 80000
i 101 7.5   0.2 .189 5000 50000
i 101 7.625 0.2 .189 5000 80000
i 101 7.75  0.2 .189 5000 50000
i 101 7.875 0.2 .189 5000 80000

i 101 8     0.2 .189 5000 50000
i 101 8.125 0.2 .189 5000 80000
i 101 8.25  0.2 .189 5000 50000
i 101 8.375 0.2 .189 5000 80000
i 101 8.5   0.2 .189 5000 50000
i 101 8.625 0.2 .189 5000 80000
i 101 8.75  0.2 .189 5000 50000
i 101 8.875 0.2 .189 5000 80000
</CsScore>
</CsoundSynthesizer>
