<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-scan-mask-modern.csd: Scanned Strings Mask a Spectrum
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, 10, 1)  // sine hammer
Tab2@global:i = ftgen(2, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "string-128.matrxB")
Tab4@global:i = ftgen(4, 0, 128, -7, 1, 128, 1)  // uniform initial centering
Tab5@global:i = ftgen(5, 0, 128, -7, 1, 128, 1)  // uniform damping
Tab6@global:i = ftgen(6, 0, 128, -7, .01, 128, .01)  // uniform initial velocity
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)

gTableKP2@global:i = ftgen(100, 0, -128, 2, 0)
gTableKV2@global:i = ftgen(101, 0, -128, 2, 0)

gTableKP3@global:i = ftgen(1000, 0, -128, 2, 0)
gTableKV3@global:i = ftgen(1001, 0, -128, 2, 0)

gTableMorf@global:i = ftgen(2001, 0, -128, 2, 0)

instr 1

  mod:i = p4                                              // degree of midification (0-1)
  fftsize:i = 128
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1                                          // von-Hann window

  Sfile:S = "sp_hamletM.aif"
  // ain       soundin Sfile

  ain:a = pinker()

  a0:a init 0
  rate:i = 0.1

  kp2:k[] init 128
  kv2:k[] init 128

  kp3:k[] init 128
  kv3:k[] init 128

  // scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp, kmass,kmtrxstiff,kcentr,kdamp,ileft,iright,kpos,kdisplace,ain,idisp,id
  scanu2 1, rate * 1, 6, 2, 3, 4, 5, 2, 9, 0.01, 0.01, 0.1, 0.9, 0, 0, a0, 0, 2

  scanu2 1, rate / 5, 6, 2, 3, 4, 5, 1, 6, 0.03, 0.09, 0.4, 0.5, 0, 0, a0, 0, 3

  // ar scans kamp, kfreq, ifntraj, id
  // a1 scans ampdbfs(p4), cpsmidinn(p5), 7, 2

  kp2, kv2 scanmap 2, 8, 2
  kp3, kv3 scanmap 3, 2, 2

  // printks "kp[64] = %5.2f, kv[14] = %5.2f, kv[44] = %5.2f, kv[74] = %5.2f, kv[104] = %5.2f\n", .1,kp[64],kv[14],kv[44],kv[74],kv[104]

  km:k[] init 128

  morf:k = linseg:k(0, p3 * 0.2, 0, p3 * 0.2, 1, p3 * 0.2, 1, p3 * 0.2, 0, p3 * 0.2, 0) // mixing the two surfaces
  // when 0 we get kp3 - when 1 we get kp2

  km = (morf * abs(kp2)) + ((1 - morf) * abs(kp3))

  copya2ftab km, gTableMorf

  fftin:f = pvsanal(ain, fftsize, overlap, winsize, winshape) // fft-analysis of file
  fmask:f = pvsmaska(fftin, gTableMorf, mod)
  aout:a = pvsynth(fmask)                                 // resynthesize
  outs aout * 0.68, aout * 0.68
endin
</CsInstruments>
<CsScore>
// Initial displacement condition
// f1 0 128 -7 0 64 1 64 0 ; ramp
// f1 0 128 -7 0 28 0 2 1 2 0 96 0 ; a pluck that is 10 points wide on the surface

// Masses

// Spring matrices

// Centering force
// f4 0 128 -7 .001 128 1 ; ramped centering

// Damping
// f5 0 128 -7 .1 128 1 ; ramped damping

// Initial velocity - (displacement, vel, and acceleration)
// Acceleration is from stiffness matrix pos effect - increases acceleration

// Trajectories

i 1 0 20 .3
</CsScore>
</CsoundSynthesizer>
