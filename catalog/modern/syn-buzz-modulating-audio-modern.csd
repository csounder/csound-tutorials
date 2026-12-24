<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-buzz-modulating-audio-modern.csd: A Buzz into an FM Pair
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .062)
Tab7@global:i = ftgen(7, 0, 1024, 7, 0, 128, 1, 128, .6, 512, .6, 256, 0)
Tab8@global:i = ftgen(8, 0, 1024, 5, .01, 256, 1, 192, .5, 256, .5, 64, .01)

// sr = 44100

instr 1
  abuzz:a = buzz(p4, 1 / p3 * p8, p8, p6)
  k2:k = line:k(p11, p3, p12)
  a1:a = foscil(abuzz, p5, p9, p10, k2, p6)
  outall a1
endin
</CsInstruments>
<CsScore>
// Function 1 uses the GEN10 subroutine to compute a sine wave
// Function 2 uses the GEN10 subroutine to compute the first sixteen partials of a sawtooth wave
// Function 7 uses the GEN07 subroutine to compute a linear ADSR envelope function
// Function 8 uses the GEN05 subroutine to compute an exponential ADSR envelope function

//ins strt dur amp   frq   fn envfn loopfrq fc fm indx1 indx2
i 1   0    30  .134  440   1  1     30      1  1  10    1
i 1   5    10  .134  220   7  8     15      1  .5 1     10
i 1   8    3   .134  110   8  8     12      1  3  20    1
i 1   12   20  .0671 110.9 1  8     100     1  1  3     20
i 1   14   12  .0671 329.6 8  7     94      1  1  15    6
i 1   16   12  .0671 659.2 2  8     70      1  .5 3     14
i 1   18   12  .0671 329.6 1  7     67      4  1  10    2
i 1   20   12  .0671 130.8 1  8     56      1  1  1     11
i 1   22   10  .0671 440   1  2     41      1  2  20    3
</CsScore>
</CsoundSynthesizer>
