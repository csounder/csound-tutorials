<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-clarinet-modern.csd: Waveguide Clarinet, Played from a MIDI File
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8193, -27, 0, 1, 128, 1.0784, 256, 1.0784, 512, 1.1340, 1024, 1.2754, 1536, 1.3924, 2048, 1.4915, 4096, 2.1027, 5120, 2.4472, 6144, 2.8758, 8192, 3.478)

// I dont suggest lower control rates !!!!
zakinit 4, 4

instr 1                      // instr 1 acts like "the player" and instr 2 like "the instrument"
  // instr 2 must be active troughout the entire piece
  // instr 1 is activated at each note event
  ttime:i = 0.01             // transition time between two different fingerings
  rel:i = 0.01               // release time - experiment!

  // MIDI setup
  freq:i = cpsmidinn(p4)     // key

  amp:i = p5 / 127 * 600     // velocity; greater for beating clarinet
  amp = 500 + amp
  icontrol:i = zir(0)        // = 0 at compilation start time
  icontrol = (icontrol == 0 ? 1 : 0) // this swaps bores at each new event
  ziw icontrol, 0
  ziw freq, icontrol + 1     // writes fre. at zk location 1 or 2. First is 2 <-- !

  // to do: pressure equalisation. make the clarinet sensitive to ampmidi up to the beating register
  // to do: add some vibrato to the air flow:straightforward
  // possible:fluttertongue clarinet

  depth:k = linseg:k(5, 0.5, 25, 100, 20)
  speed:k = linseg:k(3, 0.2, 3, 0.5, 6.5, 100, 6)
  kvibr:k = oscil:k(depth, speed, 1)
  kp0:k = expsegr:k(10, rel, amp, 100 - 2 * rel, amp, rel, 10) // pressure envelope
  noize:k = gauss:k(0.0015 * kp0) // add some pressure-dependent breath noise
  kp0 = (kp0 + noize + kvibr)

  zkwm kp0, 3                // writes flow at zk location 3

  // weighting factor for bore swap
  // activated at each new event

  istart:i = icontrol
  end:i = 1 - istart
transition:
  weight:k = linseg:k(istart, ttime, end, p3, end)
  zkw weight, 4

output:
endin

instr 2
  // midified clarinet model
  // variable embochure model for waveguide woodwinds
  // based on a jnmr article (vol.24 pp.148-163)
  // written by gijs de bruin & maarten van walstijm
  // coded to csound by josep m comajuncosas / DEC98-FEB99
  // thanks to marteen for his valuable help

  // attached to a cilyndrical waveguide
  // for clarinet modelling

  ipi:i = 3.14159265359
  xtiny:i = 0.000000004      // small value
  numb_iter:i = 3            // number of iterations, suggested 1 to 3
  // used in the newton-rhapson method.

  // default clarinet values
  ifr:i = 2500               // reed resonance frequency
  iwr:i = 2 * ipi * ifr      // normalized in radiants/cycle
  ier:i = 44.4
  ihr:i = 0.0004             // aperture of the reed in equilibrium
  iir:i = 731                // inertance of the air above the reed
  iq:i = 1.5                 // set q=2 for lip & double reed????
  ist:i = 0.000177
  isr:i = 0.000146
  iqr:i = 5.0
  igr:i = iwr / iqr
  iur:i = 0.0231

  ic:i = 343                 // sound velocity
  rho:i = 1.21               // air density
  iz0:i = (rho * ic) / ist

  // initialise variables
  uf1:k init 0               // normal volume flow
  pm1:a init 0               // mouthpiece pressure at t=0 is 0
  apr2:a init 0              // reflected pressure wave from the tube
  kx1:k init ihr             // previous reed aperture (at t=-1)
  kx2:k init ihr             // initial reed aperture (at t=0)

  // the constants are computed as:
  iv:i = 1                   // iv = -1 (lip) or 1 (cane). Here "cane"
  it:i = 1 / sr              // sampling period

  ic1:i = 2 - iwr * iwr * it * it - igr * it
  ic2:i = igr * it - 1
  ic3:i = -it * it * iv / iur
  ic4:i = it * it * iwr * iwr
  ic6:i = isr / it
  ic7:i = -(iz0 * it / iir + 1)
  ic8:i = -it * ier / iir
  ic9:i = it / iir

  kp0:k = zkr(3)             // get flow value fron zk location 3

  adp1:a = kp0 - pm1
  kdp1:k = downsamp(adp1)    // necessary to compute a k-rate variable
  kpr2:k = downsamp(apr2)    // idem

  kx0:k = kx1
  kx1 = kx2
  kx2 = ic1 * kx1 + ic2 * kx0 + ic3 * kdp1 + ic4 * ihr

  // SOME CLIPPING for x
  kx2 = (kx2 < xtiny ? xtiny : kx2) // by now...cheap but works

  ur2:k = ic6 * (kx2 - kx1)

  id1:i = ic7
  kd2:k = ic8 / (kx2 * kx2)
  kd3:k = ic9 * (kp0 - 2 * kpr2 + iz0 * ur2) + uf1

  // NEWTON-RHAPSON iteration.

  // Uf(n) is used as initial value.

  kd4:k = kd2 * iq
  kd5:k = kd4 - kd2
  kxo:k = uf1

  counter:k = numb_iter      // reinitialise counter
iter:

  bsaxo:k = abs(kxo)
  sign:k = bsaxo             // temp. variable
  sign_axo:k = (sign < 0 ? -1 : 1) // can be pulled out of the loop?
  bsaxoq1:k = pow:k(bsaxo, (iq - 1)) // abs(x0)^(q-1)
  bsaxoq:k = bsaxo * bsaxoq1

  kxo = (kd5 * sign_axo * bsaxoq - kd3) / (id1 + kd4 * bsaxoq1)

  counter = counter - 1
  if counter > 0 goto iter   // iterate inumb_iter times

  uf2:k = kxo                // get value

  ub2:k = uf2 - ur2          // total volume flow for next pass
  pi2:a = iz0 * ub2 + apr2   // ingoing pressure wave into the tube
  pm2:a = pi2 + apr2         // mouthpiece pressure

  // cilyndrical waveguide (lowpass inverting)
  // bore logic : swap if a new note has started
  // this feature allows playing legato notes

  kbore1:k = zkr(1)
  kbore2:k = zkr(2)
  // this conditional is normally skipped except at init time
  // when BORE1 can have its lenght undefined
  kbore1 = (kbore1 == 0 ? kbore2 : kbore1)
  weight:k = zkr(4)

  // table lookup for fine tuning up to .08*SR (about 3500HZ at SR = 44100)

  bore1n:k = kbore1 / sr
  freqncorr:k = tablei:k(bore1n / 0.08, 2, 1, 0, 0)
  kbore1 = kbore1 * freqncorr

  bore2n:k = kbore2 / sr
  freqncorr = tablei:k(bore2n / 0.08, 2, 1, 0, 0)
  kbore2 = kbore2 * freqncorr

  dlt1:k = 1 / kbore1
  dlt2:k = 1 / kbore2

  // calculations for fractional delay interpolation filter
  dltn1:k = int(sr * dlt1)
  dltn2:k = int(sr * dlt2)
  dltf1:k = frac(sr * dlt1)  // note than time=int(time)+frac(time) ;-)
  dltf2:k = frac(sr * dlt2)

  // pressure sent to two bores in parallel
bore1:
  temp11:a delayr 1 / 20
  pi31:a = deltapn(dltn1 / 4)
  fdf11:a = biquad(pi31, 1 - dltf1, dltf1, 0, 1, 0, 0)
  delayw pi2
  temp12:a delayr 1 / 20
  pr31:a = deltapn(dltn1 / 4)
  prf1:a = butterlp(-pr31, p4)
  fdf12:a = biquad(prf1, 1 - dltf1, dltf1, 0, 1, 0, 0)
  delayw fdf11

bore2:
  temp21:a delayr 1 / 20
  pi32:a = deltapn(dltn2 / 4)
  fdf21:a = biquad(pi32, 1 - dltf2, dltf2, 0, 1, 0, 0)
  delayw pi2
  temp22:a delayr 1 / 20
  pr32:a = deltapn(dltn2 / 4)
  prf2:a = butterlp(-pr32, p4)
  fdf22:a = biquad(prf2, 1 - dltf2, dltf2, 0, 1, 0, 0)
  delayw fdf21

  // signal back into the bore
  pr3:a = weight * fdf12 + (1 - weight) * fdf22
  // output signal
  pi3:a = weight * fdf11 + (1 - weight) * fdf21

  // sound output

  aout:a = butterhp(pi3, p4 * 1.1)
  outall aout * 0.0031       // crude scaling

  // update variables for next pass
  uf1 = uf2
  pm1 = pm2
  apr2 = pr3

  // <some clipping for x> indicates that x must be restricted to be positive.
  // in real clarinets , there is no rigid clipping,
  // but rather a smoothened clipping curve.
  // this will improve the sound a lot for "beating read".

  zkcl 3, 3                  // clean mixer
endin
</CsInstruments>
<CsScore>
// Tuning table calibrated from 55 hz up to 2640 hz
// This table goes from dc to 0.08*sr only !

// Note the clarinet is still terribly out of tune
// DATA USED FOR THIS TABLE :
// Expected freq. -> corr. factor (multiply expected freq. by this)
// 55   =  0.001*sr ->  * 1.0784 (at  0.015th of the table length):point 128
// 110  =  0.0025*sr->  * 1.0784 (at  0.031th of the table length):point 256
// 220  =  0.005*sr ->  * 1.1340 (at  0.0625th of the table length):point 512
// 440  =  0.01*sr  ->  * 1.2754 (id. at  0.125):point 1024
// 660 = 0.015*sr -> * 1.3924 :point 1536
// 880  =  0.02*sr  ->  * 1.4915 (id. at  0.25):point 2048
// 1320 = 0.03*sr -> * 1.8308 :point 3072
// 1760 = 0.04*sr -> * 2.1027 (id. at 0.5):point 4096
// 1980 = 0.045*sr -> * 2.2423 :point 4096
// 2200 = 0.05*sr -> * 2.4472 :point 5120
// 2640 = 0.06*sr -> * 2.8758 :point 6144
// 3520 = 0.08*sr -> * 3.478 (id. at 1):point 8192

t 0 90
// I1: INSTRUMENT NUMBER
// PARAMETER 2: START TIME OF NOTE EVENT
// PARAMETER 3: DURATION OF NOTE EVENT

i 2 0 50 1500
// THE MIDI FILE, WRITTEN OUT
//  Start  Dur   Key Velocity
i 1 0.000  0.264 74  85
i 1 0.276  1.919 77  85
i 1 2.482  0.264 74  85
i 1 2.757  0.080 72  85
i 1 2.849  0.080 74  85
i 1 2.941  0.080 72  85
i 1 3.033  0.264 70  85
i 1 3.309  0.264 72  85
i 1 3.585  0.264 74  85
i 1 3.860  0.080 72  85
i 1 3.952  0.080 74  85
i 1 4.044  0.080 72  85
i 1 4.136  0.264 70  85
i 1 4.412  0.264 74  85
i 1 4.687  0.540 66  85
i 1 5.239  0.540 70  85
i 1 5.790  0.540 74  85
i 1 6.342  0.264 77  85
i 1 6.893  0.540 65  85
i 1 7.445  0.264 62  85
i 1 7.721  0.540 65  85
i 1 8.272  0.540 66  85
i 1 8.824  0.816 67  85
i 1 9.651  1.367 74  85
i 1 11.305 0.264 65  85
i 1 11.581 0.264 67  85
i 1 11.857 0.264 68  85
i 1 12.132 0.264 69  85
i 1 12.408 0.540 74  85
i 1 12.960 0.264 69  85
i 1 13.235 0.264 72  85
i 1 13.511 0.540 72  85
i 1 14.062 0.402 72  85
i 1 14.476 0.126 70  85
i 1 14.614 0.126 65  85
i 1 14.752 0.126 62  85
i 1 14.890 0.126 72  85
i 1 15.028 0.126 70  85
i 1 15.165 0.126 65  85
i 1 15.303 0.126 62  85
i 1 15.441 1.091 70  85
i 1 16.820 0.264 61  85
i 1 17.096 0.172 62  85
i 1 17.279 0.172 65  85
i 1 17.463 0.172 67  85
i 1 17.647 0.264 70  85
i 1 17.923 0.264 67  85
i 1 18.199 0.264 70  85
i 1 18.474 0.264 67  85
i 1 18.750 1.091 70  85
i 1 20.129 0.264 72  85
i 1 20.404 0.264 73  85
i 1 20.680 0.264 74  85
i 1 20.956 0.264 82  85
i 1 21.232 0.080 79  85
i 1 21.324 0.080 82  85
i 1 21.415 0.080 79  85
i 1 21.507 0.264 74  85
i 1 21.783 0.264 70  85
i 1 22.059 0.264 67  85
i 1 22.335 0.816 77  85
i 1 23.162 0.264 77  85
i 1 23.437 0.264 75  85
i 1 23.713 0.540 77  85
i 1 24.265 1.091 75  85
i 1 25.368 0.264 67  85
i 1 25.643 0.264 70  85
i 1 25.919 0.264 72  85
i 1 26.195 0.264 75  85
i 1 26.746 0.816 75  85
i 1 27.574 0.264 72  85
i 1 27.849 0.264 70  85
i 1 28.125 0.264 66  85
i 1 28.401 0.264 63  85
i 1 28.676 0.264 62  85
i 1 28.952 0.264 60  85
i 1 29.228 0.264 65  85
i 1 29.504 0.264 63  85
i 1 29.779 0.264 68  85
i 1 30.055 0.264 66  85
i 1 30.331 0.264 71  85
i 1 30.607 0.264 70  85
i 1 30.882 1.091 74  85
i 1 31.985 0.264 64  85
i 1 32.261 0.264 65  85
i 1 32.537 0.172 70  85
i 1 32.721 0.172 74  85
i 1 32.904 0.172 77  85
i 1 33.088 0.264 81  85
i 1 33.364 0.264 79  85
i 1 33.640 0.264 86  85
i 1 33.915 0.264 81  85
i 1 34.191 0.264 79  85
i 1 34.467 0.264 74  85
i 1 34.743 0.264 69  85
i 1 35.018 0.264 67  85
i 1 35.294 0.264 74  85
i 1 35.570 0.816 79  85
i 1 36.397 0.264 74  85
i 1 36.673 0.264 70  85
i 1 36.949 0.264 67  85
i 1 37.224 0.264 62  85
i 1 37.500 0.540 70  85
i 1 38.051 0.264 62  85
i 1 38.327 0.816 67  85
i 1 39.430 0.264 81  85
i 1 39.706 0.172 84  85
i 1 39.890 0.172 79  85
i 1 40.074 0.172 82  85
i 1 40.257 0.172 77  85
i 1 40.441 0.172 81  85
i 1 40.625 0.172 75  85
i 1 40.809 0.172 79  85
i 1 40.993 0.172 74  85
i 1 41.176 0.172 77  85
i 1 41.360 0.172 72  85
i 1 41.544 0.172 73  85
i 1 41.728 0.172 74  85
i 1 41.912 0.172 77  85
i 1 42.096 0.172 74  85
i 1 42.279 0.172 75  85
i 1 42.463 0.172 78  85
i 1 42.647 0.172 75  85
i 1 42.831 0.172 76  85
i 1 43.015 0.172 77  85
i 1 43.199 0.172 81  85
i 1 43.382 0.172 78  85
i 1 43.566 0.172 79  85
i 1 43.750 0.172 80  85
i 1 43.934 0.172 81  85
i 1 44.118 0.264 82  85
i 1 44.393 0.264 79  85
i 1 44.669 0.264 74  85
i 1 44.945 0.264 70  85
i 1 45.221 1.091 67  85
i 1 46.324 0.264 81  85
i 1 46.599 0.264 79  85
i 1 46.875 0.264 74  85
i 1 47.151 0.264 72  85
i 1 47.426 0.540 77  85
i 1 47.978 0.264 74  85
i 1 48.254 0.264 72  85
i 1 48.529 0.264 72  85
i 1 48.805 0.264 70  85
</CsScore>
</CsoundSynthesizer>
