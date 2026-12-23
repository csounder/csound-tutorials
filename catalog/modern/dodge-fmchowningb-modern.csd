<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-fmchowningb-modern.csd: Chowning FM Instrument B
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 85.33, 1, 85.33, .75, 85.33, .65, 170.66, .50, 85.33, 0)
Tab3@global:i = ftgen(3, 0, 513, 7, 0, 100, 1, 392, .9, 20, 0)
Tab4@global:i = ftgen(4, 0, 513, 7, 0, 100, 1, 412, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, 1, 512, .001)
Tab6@global:i = ftgen(6, 0, 513, 5, .7, 16, .8, 48, 1, 64, .8, 128, .2, 256, .001)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 12, 1, 52, 0, 460, 0)
Tab8@global:i = ftgen(8, 0, 513, 7, 0, 512, 1)
Tab9@global:i = ftgen(9, 0, 513, 5, .001, 512, 1)
Tab10@global:i = ftgen(10, 0, 512, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)
Tab11@global:i = ftgen(11, 0, 512, 10, 1, .5, .3, .25, .2, .167, .14, .125, .111)
Tab12@global:i = ftgen(12, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab13@global:i = ftgen(13, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)
Tab14@global:i = ftgen(14, 0, 513, 5, .1, 32, 1, 480, .01)
Tab15@global:i = ftgen(15, 0, 513, 7, 1, 256, 0, 256, 1)

instr 1
  dur:i = p3             // duration of note
  modur:i = 1 / p3       // FREQ OF MOD ENVELOPE OSC IN Hz (1/dur)
  cardur:i = 1 / p3      // FREQ OF CAR ENVELOPE OSC IN Hz (1/dur)
  amp:i = p4             // amplitude of FM signal
  freqcar:i = p5         // frequency of carrier in Hz
  freqmod:i = p6         // frequency of modulator in Hz
  baseindex:i = p7 * p6  // set steady state mod index (p7 = 0,...,n)
  peakindex:i = p8 * p6  // set peak of dynamic index (p8 = 0,...,n)
  offsetindex:i = peakindex - baseindex // calculate offset of dynamic mod index
  modampfun:i = p9       // set modulator envelope function
  carampfun:i = p10      // set carrier envelope function
  modsigfun:i = p11      // set modulator wave function
  carsigfun:i = p12      // set carrier wave function

  ampmod:k = oscil:k(offsetindex, modur, modampfun)
  ampcar:k = oscil:k(amp, cardur, carampfun)
  modsig:a = oscil:a(ampmod + baseindex, freqmod, modsigfun)
  fmsig:a = oscil:a(ampcar, freqcar + modsig, carsigfun)
  outall fmsig
endin
</CsInstruments>
<CsScore>
// chowning1.sco
// Sine Wave
// ADSR Trumpet Envelope - fig 1.11
// AR Woodwind Envelope for Carrier - fig 1.12
// Gated Woodwind Envelope for Modulator - fig 1.13
// Exponential decaying envelope for bell-like timbres.
// Modification of Exponential envelope for drumlike sounds
// Modulator envelope for wood-drum sounds
// Ramp
// Exponential rise
// Triangular Wave
// Sawtooth Wave
// Square Wave
// Narrow Pulse
// Exponential rise and decay
// Reverse pyramid
// ins    strt    dur     amp     fc      fm      strtndx pkndx   modenv  carenv  modfun  carfun
// Brass Timbre
i 1 0 .5 .61 440 440 0 5 2 2 1 1
i 1 1 1  .61 220 220 0 5 2 2 1 1
i 1 3 .5 .61 110 110 0 5 2 2 1 1
i 1 4 2  .61 55  55  0 5 2 2 1 1
s
// Bassoon Timbre
i 1 0 .5 .61 2000 400 0 1.5 4 3 1 1
i 1 1 1  .61 1000 200 0 1.5 4 3 1 1
i 1 3 .5 .61 500  100 0 1.5 4 3 1 1
i 1 4 2  .61 250  50  0 1.5 4 3 1 1
s
// Reed Timbre
i 1 0 .5 .61 600 400 4 2 4 3 1 1
i 1 1 2  .61 300 200 4 2 4 3 1 1
i 1 4 .5 .61 150 50  4 2 4 3 1 1
i 1 5 3  .61 75  25  4 2 4 3 1 1
s
// Bell Timbre
i 1 0  10 .61 200 280 0 10 5 5 1 1
i 1 11 20 .61 50  70  0 20 5 5 1 1
s
// Wood-drum Timbre
i 1 0   .2 .61 40  27.5 0 25 7 6 1 1
i 1 .5  .2 .61 80  55   0 25 7 6 1 1
i 1 1   .2 .61 160 110  0 25 7 6 1 1
i 1 1.5 .2 .61 320 220  0 25 7 6 1 1
e
</CsScore>
</CsoundSynthesizer>
