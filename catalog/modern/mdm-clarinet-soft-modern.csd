<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-clarinet-soft-modern.csd: A Clarinet with a Player
// Gijs de Bruin, Maarten van Walstijn and Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // GEN10
Tab2@global:i = ftgen(2, 0, 8193, -27, 0, 1, 128, 1.0784, 256, 1.0784, 512, 1.1340, 1024, 1.2754, 1536, 1.3924, 2048, 1.4915, 4096, 2.1027, 5120, 2.4472, 6144, 2.8758, 8192, 3.478)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

zakinit 4, 4

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1                          // instr 1 acts like "the player" and instr 2 like "the instrument"
  // instr 2 must be active troughout the entire piece
  // instr 1 is activated at each note event

  // [MIDI setup]
  frequency:i = pchmidinn(p4)

  freq:i = cpsmidinn(p4)

  ttime:i = 1 / freq             // transition time between two different fingerings
  att:i = 0.5 / freq             // attack time
  rel:i = 4 / freq               // release time - experiment!

  amp:i = 500 * p5 / 127
  amp7:k = midictrl:k(7, 100)
  amp7 = amp7 / 128

  amp = 500 + amp
  icontrol:i = zir(0)            // = 0 at compilation start time
  icontrol = (icontrol == 0 ? 1 : 0) // this swaps bores at each new event
  ziw icontrol, 0
  ziw freq, icontrol + 1         // writes fre. at zk location 1 or 2. First is 2 <-- !

  // [to do: compensate flow needed to reach beating related to frequency]
  depth:k = linseg:k(5, 0.5, 25, 100, 20) // fix this
  speed:k = linseg:k(3, 0.2, 3, 0.5, 6.5, 100, 6) // fix this
  kvibr:k = oscil:k(depth, speed, 1)
  kp0:k = expsegr:k(10, att, amp, 100 - att - rel, amp, rel, 10) // pressure envelope
  noize:k = gauss:k(0.0015 * kp0) // add some pressure-dependent breath noise
  kp0 = (kp0 + noize + kvibr) * amp7

  zkwm kp0, 3                    // writes flow at zk location 3

  // weighting factor for bore swap
  // activated at each new event
  istart:i = icontrol
  end:i = 1 - istart

transition:
  weight:k = linseg:k(istart, ttime, end, 100, end)
  zkw weight, 4

output:

endin

instr 2

  ipi:i = 3.14159265359
  // ixtiny   =         0.000000004                                                 ; small value
  numb_iter:i = 3                // number of iterations, suggested 1 to 3
  // used in the Newton-Rhapson method.

  // default clarinet values
  ifr:i = 2500                   // reed resonance frequency
  iwr:i = 2 * ipi * ifr          // normalized in radians/cycle
  ier:i = 44.4                   // = B^(-3/2) where B = airflow constant ~ 0.08
  ihr:i = 0.0004                 // aperture of the reed in equilibrium
  iir:i = 731                    // inertance of the air above the reed
  iq:i = 1.5                     // set q=2 for lip & double reed????
  ist:i = 0.000177
  isr:i = 0.000146
  iqr:i = 5.0
  igr:i = iwr / iqr
  iur:i = 0.0231

  ic:i = 343                     // sound velocity
  rho:i = 1.21                   // air density
  iz0:i = (rho * ic) / ist

  // [initialise variables]
  uf1:k init 0                   // normal volume flow
  pm1:a init 0                   // mouthpiece pressure at t=0 is 0
  apr2:a init 0                  // reflected pressure wave from the tube
  kx1:k init ihr                 // previous reed aperture (at t=-1)
  kx2:k init ihr                 // initial reed aperture (at t=0)

  // [the constants are computed as:]
  iv:i = 1                       // iv = -1 (lip) or 1 (cane). Here "cane"
  it:i = 1 / sr                  // sampling period

  ic1:i = 2 - iwr * iwr * it * it - igr * it
  ic2:i = igr * it - 1
  ic3:i = -it * it * iv / iur
  ic4:i = it * it * iwr * iwr
  ic6:i = isr / it
  ic7:i = -(iz0 * it / iir + 1)
  ic8:i = -it * ier / iir
  ic9:i = it / iir

  kp0:k = zkr(3)                 // get flow value fron zk location 3

  adp1:a = kp0 - pm1
  kdp1:k = downsamp(adp1)        // necessary to compute a k-rate variable
  kpr2:k = downsamp(apr2)        // idem

  kx0:k = kx1
  kx1 = kx2
  kx2 = ic1 * kx1 + ic2 * kx0 + ic3 * kdp1 + ic4 * ihr

  // [clipping routine for clarinet beating]

  // the routine uses a value kclipd that sets the distance bewteen
  // kclipg and kclipx1. So for high values of kclipd, the clipping is
  // very 'soft'. and for kclipd=0 there is no softening at all,
  // and the clipping is equivalent to the way we have it now.

  // Clipping Routine for clarinet beating
  // the clipping routine has two control parameters:
  // kclipg = minimum value for x to clip at
  // kclipm = 'softness' of clipping: m corresponds to
  // the half-width (kclipd) of the range in which the clipping
  // does 'circular' waveshaping
  // kclipm is experessed in fraction(0 to 1) of the equilibrium opening ihr
  // 0 means no softening at all
  // 1 means very much softening

  // [example values]
  cliph:k = ihr
  clipg:k = 0.00005
  clipm:k = 0.4                  // 0.5;

  // [initialisation part of the clipping routine]
  clipd:k = clipm * cliph
  clipk:k = 1 - sqrt(2)
  clipx1:k = clipg - clipd
  clipa:k = clipx1
  clipr:k = (clipa - clipg) / clipk
  clipb:k = clipr + clipg
  clipx2:k = (clipx1 + clipb) / 2

  // [the routine itself]

  if kx2 < clipx1 goto full
  goto nofull

full:
  kx2 = clipg                    // full clipping
  goto clipped

nofull:
  if kx2 > clipx2 goto noclip
  goto nonoclip

noclip:
  kx2 = kx2                      // no clipping
  goto clipped

nonoclip:
  kx2 = clipb - sqrt(clipr * clipr - (kx2 - clipx1) * (kx2 - clipx1)) // circular (soft) clipping

clipped:
  // kur2     =         ic6*(kx2 - kx1)                                             ; must compensate for the phase delay induced by kur2!
  ur2:k = 0                      // in tune!!!!!!!

  id1:i = ic7
  kd2:k = ic8 / (kx2 * kx2)
  kd3:k = ic9 * (kp0 - 2 * kpr2 + iz0 * ur2) + uf1

  // [NEWTON-RHAPSON iteration.]
  // Uf(n) is used as initial value.

  kd4:k = kd2 * iq
  kd5:k = kd4 - kd2
  kxo:k = uf1
  counter:k = numb_iter          // reinitialise counter

iter:
  bsaxo:k = abs(kxo)
  sign:k = bsaxo                 // temp. variable
  sign_axo:k = (sign < 0 ? -1 : 1)
  bsaxoq1:k = bsaxo^(iq - 1)
  bsaxoq:k = bsaxo * bsaxoq1

  kxo = (kd5 * sign_axo * bsaxoq - kd3) / (id1 + kd4 * bsaxoq1)

  counter = counter - 1

  if counter > 0 goto iter       // iterate inumb_iter times

  uf2:k = kxo                    // get value

  ub2:k = uf2 - ur2              // total volume flow for next pass
  pi2:a = iz0 * ub2 + apr2       // ingoing pressure wave into the tube
  pm2:a = pi2 + apr2             // mouthpiece pressure

  // [CILYNDRICAL WAVEGUIDE (lowpass inverting)]
  // bore logic : swap if a new note has started
  // this feature allows playing legato notes
  kbore1:k = zkr(1)
  kbore2:k = zkr(2)

  // this conditional is normally skipped except at init time
  // when BORE1 can have its lenght undefined
  kbore1 = (kbore1 == 0 ? kbore2 : kbore1)
  weight:k = zkr(4)

  // kdlt1    =         -10/sr+1/kbore1                                             ; compensate for the Ur term
  // kdlt2    =         -10/sr+1/kbore2
  dlt1:k = 1 / kbore1
  dlt2:k = 1 / kbore2

  // calculations for fractional delay interpolation filter
  // by now a simple linear interpolator
  dltn1:k = int(sr * dlt1 / 2)
  dltn2:k = int(sr * dlt2 / 2)
  dltf1:k = frac(sr * dlt1 / 2)  // note than time=int(time)+frac(time) ;-)
  dltf2:k = frac(sr * dlt2 / 2)

  // [pressure sent to two bores in parallel]
bore1:
  temp11:a delayr 1 / 20
  pi31:a = deltapn(-20 + dltn1)

  // [reflectance fir filter designed in matlab by maarten]
  prf1:a = filter2:a(-pi31, 41, 0, -0.008343209925866, -0.007910950033872, -0.007620518287642, -0.006738665808330, -0.005916797248747, -0.004374587750018, -0.002725030499174, -0.000144882597869, 0.002777627331931, 0.006883107580930, 0.011573388562796, 0.017661143743584, 0.024485754828736, 0.032770073690024, 0.041721937043204, 0.051891016477932, 0.062252942559435, 0.073035907154156, 0.082761104355788, 0.090717776376361, 0.093643123844425, 0.090717776376361, 0.082761104355788, 0.073035907154156, 0.062252942559435, 0.051891016477932, 0.041721937043204, 0.032770073690024, 0.024485754828736, 0.017661143743584, 0.011573388562796, 0.006883107580930, 0.002777627331931, -0.000144882597869, -0.002725030499174, -0.004374587750018, -0.005916797248747, -0.006738665808330, -0.007620518287642, -0.007910950033872, -0.008343209925866)
  fdf12:a = biquad(prf1, 1 - dltf1, dltf1, 0, 1, 0, 0)
  delayw pi2

bore2:
  temp21:a delayr 1 / 20
  pi32:a = deltapn(-20 + dltn2)

  // [reflectance fir filter designed in matlab by maarten]
  prf2:a = filter2:a(-pi32, 41, 0, -0.008343209925866, -0.007910950033872, -0.007620518287642, -0.006738665808330, -0.005916797248747, -0.004374587750018, -0.002725030499174, -0.000144882597869, 0.002777627331931, 0.006883107580930, 0.011573388562796, 0.017661143743584, 0.024485754828736, 0.032770073690024, 0.041721937043204, 0.051891016477932, 0.062252942559435, 0.073035907154156, 0.082761104355788, 0.090717776376361, 0.093643123844425, 0.090717776376361, 0.082761104355788, 0.073035907154156, 0.062252942559435, 0.051891016477932, 0.041721937043204, 0.032770073690024, 0.024485754828736, 0.017661143743584, 0.011573388562796, 0.006883107580930, 0.002777627331931, -0.000144882597869, -0.002725030499174, -0.004374587750018, -0.005916797248747, -0.006738665808330, -0.007620518287642, -0.007910950033872, -0.008343209925866)
  fdf22:a = biquad(prf2, 1 - dltf2, dltf2, 0, 1, 0, 0)
  delayw pi2

  // [signal reaching the bore closed end]
  pr3:a = weight * fdf12 + (1 - weight) * fdf22

  pi3:a = weight * pi31 + (1 - weight) * pi32

  // [sound output]
  aout:a = butterhp(pi3, p4 * 1.1)
  outall (aout * 100) / 1928     // crude scaling

  // [update variables for next pass]
  uf1 = uf2
  pm1 = pm2
  apr2 = pr3

  zkcl 3, 3                      // clean mixer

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
// i1: INSTRUMENT NUMBER
// PARAMETER 2: START TIME OF NOTE EVENT
// PARAMETER 3: DURATION OF NOTE EVENT

i 2 0 50 1500

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
