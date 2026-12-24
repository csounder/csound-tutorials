<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-dx7-espace-modern.csd: Space Sounds for a DX7
// Russell Pinkston. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 128, 7, 0, 10, .003, 10, .013, 10, .031, 10, .079, 10, .188, 10, .446, 5, .690, 5, 1.068, 5, 1.639, 5, 2.512, 5, 3.894, 5, 6.029, 5, 9.263, 4, 13.119, 29, 13.119)
Tab3@global:i = ftgen(3, 0, 128, 7, 0, 128, 1)
Tab5@global:i = ftgen(5, 0, 128, -7, .00001, 31, .00001, 4, .02, 5, .06, 10, .14, 10, .24, 10, .35, 10, .50, 10, .70, 5, .86, 4, 1.0, 29, 1.0)
Tab7@global:i = ftgen(7, 0, 128, -7, .00001, 10, .25, 10, .35, 10, .43, 10, .52, 10, .59, 10, .70, 10, .77, 10, .84, 10, .92, 9, 1.0, 29, 1.0)
Tab8@global:i = ftgen(8, 0, 128, -7, 0, 10, .000477, 10, .002, 10, .00493, 10, .01257, 10, .02992, 10, .07098, 5, .10981, 5, .16997, 5, .260855, 5, .39979, 5, .61974, 5, .95954, 5, 1.47425, 4, 2.08795, 29, 2.08795)
Tab9@global:i = ftgen(9, 0, 129, 9, .25, 1, 0)
Tab10@global:i = ftgen(10, 0, 8, -7, 0, 8, 1)
Tab11@global:i = ftgen(11, 0, 8, -7, 0, 8, 7)
Tab12@global:i = ftgen(12, 0, 32, -2, 99, 1, 86, 26, 20, 31, 99, 95, 41, 0, 0, 0, 0.500000, 0, 0)
Tab13@global:i = ftgen(13, 0, 32, -2, 72, 2, 86, 26, 20, 30, 99, 95, 41, 0, 0, 0, 0.800000, 0, 0)
Tab14@global:i = ftgen(14, 0, 32, -2, 74, 1, 18, 30, 15, 39, 87, 87, 0, 0, 0, 0, 0.745000, 0, 0)
Tab15@global:i = ftgen(15, 0, 32, -2, 84, 2, 18, 30, 15, 22, 95, 87, 0, 0, 0, 0, 3.000000, 0, 0)
Tab16@global:i = ftgen(16, 0, 32, -2, 82, 7, 18, 30, 15, 18, 95, 87, 0, 0, 0, 0, 1.400000, 0, 0)
Tab17@global:i = ftgen(17, 0, 32, -2, 36, 2, 23, 25, 7, 14, 86, 96, 0, 0, 0, 0, 1.200000, 0, 0)
Tab18@global:i = ftgen(18, 0, 8192, 10, 1)  // Sine wave for delay line modulation
Tab19@global:i = ftgen(19, 0, 16384, 9, .5, -1, 0)  // Inverted half-sine for phaser modulation

gsig2@global:a init 0            // global variable for phase-shifter
ga1@global:a init 0

// Russell Pinkston's DX7 Algorithm 16 Instrument

instr 1
  // ihold                           ;turn on note indefinitely
  dur:i = abs(p3)
  base:i = cpspch(p4)            // p4 is keyboard pitch
  roct:i = octpch(p4)
  rbase:i = octpch(4.09)         // base of rate scl table
  rrange:i = octpch(13.06) - rbase
  iveloc:i = p5                  // 0 <= p5 <= 127
  op1fn:i = p10                  // param tables for ops
  op2fn:i = p11
  op3fn:i = p12
  op4fn:i = p13
  op5fn:i = p14
  op6fn:i = p15
  ampfn:i = p16                  // amp/level map function
  pkamp:i = p17                  // scale for converter
  rsfn:i = p18                   // rate scaling function
  devfn:i = p19                  // level/pkdev map func
  risefn:i = p20                 // eg rise rate fn
  decfn:i = p21                  // eg decay rate fn
  vsfn:i = p22                   // vel sensitivity fn
  velfn:i = p23                  // vel/amp fac map fn
  iveloc = table:i(iveloc, velfn) // map this note's veloc
  feedfn:i = p24
  feed:i = table:i(p25, feedfn)  // 0 <= p25 <= 7 (feedbk)
  feed = feed / (2 * 3.14159)    // dev in radians
  detfac:i = 4                   // max detuning divisor
  map128:i = 127 / 99            // mapping constant 99->127
  rscl:i = table:i((roct - rbase) / rrange * 127, rsfn)
  rscl = rscl * 6
  iop:i = 1                      // start loop with op1
  opfn:i = op1fn

loop:
  // read operator parameters
  lvl:i = table:i(0, opfn)
  vel:i = table:i(1, opfn)
  egr1:i = table:i(2, opfn)
  egr2:i = table:i(3, opfn)
  egr3:i = table:i(4, opfn)
  egr4:i = table:i(5, opfn)
  egl1:i = table:i(6, opfn)
  egl2:i = table:i(7, opfn)
  egl3:i = table:i(8, opfn)
  egl4:i = table:i(9, opfn)
  ams:i = table:i(10, opfn)
  imode:i = table:i(11, opfn)
  freq:i = table:i(12, opfn)
  det:i = table:i(13, opfn)
  rss:i = table:i(14, opfn)
  // initialize operator
  ihz:i = (imode > 0 ? freq : base * freq) + det / detfac
  amp:i = lvl / 99               // rescale to 0 -> 1
  vfac:i = table:i(vel, vsfn)

  egl1 = amp * egl1
  egl2 = amp * egl2
  egl3 = amp * egl3
  egl4 = amp * egl4

  egl1 = egl1 * (1 - vfac) + egl1 * vfac * iveloc
  egl2 = egl2 * (1 - vfac) + egl2 * vfac * iveloc
  egl3 = egl3 * (1 - vfac) + egl3 * vfac * iveloc
  egl4 = egl4 * (1 - vfac) + egl4 * vfac * iveloc

  irs:i = rscl * rss
  egr1 = (egr1 + irs > 99 ? 99 : egr1 + irs)
  egr2 = (egr2 + irs > 99 ? 99 : egr2 + irs)
  egr3 = (egr3 + irs > 99 ? 99 : egr3 + irs)
  egr4 = (egr4 + irs > 99 ? 99 : egr4 + irs)

  rfn:i = (egl1 > egl4 ? risefn : decfn)
  egd1:i = table:i(egr1, rfn)    // convert rate->dur
  pct1:i = table:i(egl4, rfn + 1) // pct fn is next one
  pct2:i = table:i(egl1, rfn + 1)
  egd1 = abs(egd1 * pct1 - egd1 * pct2)
  egd1 = (egd1 == 0 ? 0.001 : egd1)

  rfn = (egl2 > egl1 ? risefn : decfn)
  egd2:i = table:i(egr2, rfn)
  pct1 = table:i(egl1, rfn + 1)
  pct2 = table:i(egl2, rfn + 1)
  egd2 = abs(egd2 * pct1 - egd2 * pct2)
  egd2 = (egd2 == 0 ? 0.001 : egd2)

  rfn = (egl3 > egl2 ? risefn : decfn)
  egd3:i = table:i(egr3, rfn)
  pct1 = table:i(egl2, rfn + 1)
  pct2 = table:i(egl3, rfn + 1)
  egd3 = abs(egd3 * pct1 - egd3 * pct2)
  egd3 = (egd3 == 0 ? 0.001 : egd3)

  egd4:i = table:i(egr4, decfn)
  if (egl3 <= egl4) igoto resume
  pct1 = table:i(egl3, rfn + 1)
  pct2 = table:i(egl4, rfn + 1)
  egd4 = abs(egd4 * pct1 - egd4 * pct2)
  egd4 = (egd4 == 0 ? 0.001 : egd4)
resume:
  if (iop > 1) igoto op2
op1:
  i1egd1:i = egd1
  i1egd2:i = egd2
  i1egd3:i = egd3
  i1egd4:i = egd4
  i1egl1:i = egl1
  i1egl2:i = egl2
  i1egl3:i = egl3
  i1egl4:i = egl4
  i1ams:i = ams
  i1hz:i = ihz
  iop = iop + 1
  opfn = op2fn
  igoto loop

op2:
  if (iop > 2) igoto op3
  i2egd1:i = egd1
  i2egd2:i = egd2
  i2egd3:i = egd3
  i2egd4:i = egd4
  i2egl1:i = egl1
  i2egl2:i = egl2
  i2egl3:i = egl3
  i2egl4:i = egl4
  i2ams:i = ams
  i2hz:i = ihz
  iop = iop + 1
  opfn = op3fn
  igoto loop

op3:
  if (iop > 3) igoto op4
  i3egd1:i = egd1
  i3egd2:i = egd2
  i3egd3:i = egd3
  i3egd4:i = egd4
  i3egl1:i = egl1
  i3egl2:i = egl2
  i3egl3:i = egl3
  i3egl4:i = egl4
  i3ams:i = ams
  i3hz:i = ihz
  iop = iop + 1
  opfn = op4fn
  igoto loop

op4:
  if (iop > 4) igoto op5
  i4egd1:i = egd1
  i4egd2:i = egd2
  i4egd3:i = egd3
  i4egd4:i = egd4
  i4egl1:i = egl1
  i4egl2:i = egl2
  i4egl3:i = egl3
  i4egl4:i = egl4
  i4ams:i = ams
  i4hz:i = ihz
  iop = iop + 1
  opfn = op5fn
  igoto loop

op5:
  if (iop > 5) igoto op6
  i5egd1:i = egd1
  i5egd2:i = egd2
  i5egd3:i = egd3
  i5egd4:i = egd4
  i5egl1:i = egl1
  i5egl2:i = egl2
  i5egl3:i = egl3
  i5egl4:i = egl4
  i5ams:i = ams
  i5hz:i = ihz
  iop = iop + 1
  opfn = op6fn
  igoto loop

op6:
  i6egd1:i = egd1
  i6egd2:i = egd2
  i6egd3:i = egd3
  i6egd4:i = egd4
  i6egl1:i = egl1
  i6egl2:i = egl2
  i6egl3:i = egl3
  i6egl4:i = egl4
  i6ams:i = ams
  i6hz:i = ihz
  timout dur, 999, final         // skip during final decay
  k1sus:k = linseg:k(i1egl4, i1egd1, i1egl1, i1egd2, i1egl2, i1egd3, i1egl3, 1, i1egl3)
  k2sus:k = linseg:k(i2egl4, i2egd1, i2egl1, i2egd2, i2egl2, i2egd3, i2egl3, 1, i2egl3)
  k3sus:k = linseg:k(i3egl4, i3egd1, i3egl1, i3egd2, i3egl2, i3egd3, i3egl3, 1, i3egl3)
  k4sus:k = linseg:k(i4egl4, i4egd1, i4egl1, i4egd2, i4egl2, i4egd3, i4egl3, 1, i4egl3)
  k5sus:k = linseg:k(i5egl4, i5egd1, i5egl1, i5egd2, i5egl2, i5egd3, i5egl3, 1, i5egl3)
  k6sus:k = linseg:k(i6egl4, i6egd1, i6egl1, i6egd2, i6egl2, i6egd3, i6egl3, 1, i6egl3)
  k1phs:k = k1sus
  k2phs:k = k2sus
  k3phs:k = k3sus
  k4phs:k = k4sus
  k5phs:k = k5sus
  k6phs:k = k6sus
  kgoto output
final:
  k1fin:k = linseg:k(1, i1egd4, 0, 1, 0)
  k1phs = i1egl4 + (k1sus - i1egl4) * k1fin
  k2fin:k = linseg:k(1, i2egd4, 0, 1, 0)
  k2phs = i2egl4 + (k2sus - i2egl4) * k2fin
  k3fin:k = linseg:k(1, i3egd4, 0, 1, 0)
  k3phs = i3egl4 + (k3sus - i3egl4) * k3fin
  k4fin:k = linseg:k(1, i4egd4, 0, 1, 0)
  k4phs = i4egl4 + (k4sus - i4egl4) * k4fin
  k5fin:k = linseg:k(1, i5egd4, 0, 1, 0)
  k5phs = i5egl4 + (k5sus - i5egl4) * k5fin
  k6fin:k = linseg:k(1, i6egd4, 0, 1, 0)
  k6phs = i6egl4 + (k6sus - i6egl4) * k6fin

  // Algorithm 16
  // if      k1fin > 0 kgoto output  ;test carrier sigs
  // turnoff                 ;when carrier oscil(s) done, turn off.
output:
  k1gate:k = tablei:k(k1phs, ampfn) // use ampfn for any carrier
  k2gate:k = tablei:k(k2phs, devfn) // use devfn for any modulator
  k3gate:k = tablei:k(k3phs, devfn)
  k4gate:k = tablei:k(k4phs, devfn)
  k5gate:k = tablei:k(k5phs, devfn)
  k6gate:k = tablei:k(k6phs, devfn)

  a6sig:a init 0                 // initialize for feedback
  a6phs:a = phasor:a(i6hz)
  a6sig = tablei:a(a6phs + a6sig * feed, 1, 1, 0, 1)
  a6sig = a6sig * k6gate

  a5phs:a = phasor:a(i5hz)
  a5sig:a = tablei:a(a5phs + a6sig, 1, 1, 0, 1)
  a5sig = a5sig * k5gate

  a4sig:a = oscili:a(k4gate, i4hz, 1)

  a3phs:a = phasor:a(i3hz)
  a3sig:a = tablei:a(a3phs + a4sig, 1, 1, 0, 1)
  a3sig = a3sig * k3gate

  a2sig:a = oscili:a(k2gate, i2hz, 1)

  a1phs:a = phasor:a(i1hz)
  a1sig:a = tablei:a(a1phs + a2sig + a3sig + a5sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gate

  // orig with reverb ga1 = ga1 + .47 * a1sig*ipkamp
  // orig with reverb outs     ga1,ga1

  aout:a = a1sig * pkamp

  // The output of instr 19 is sent to the "ensemble" chorusing
  // section. None of the dry signal will be heard in the output.
  gsig2 = gsig2 + aout

endin

// Below is all Sean Costello's Phase shifters and FDN Reverb Orcs

instr 98                         // Ensemble section. Takes static sawtooth waves,
  // and produces an animated flanged/chorused/vibratoed
  // output. The phase shifter follows the output
  // of the ensemble.

  // Initialization of feedback variables for allpass filters.
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  ay4:a init 0
  ay5:a init 0
  ay6:a init 0

  // Initialization of variable for phaser feedback.
  feed:a init 0

  dur:i = p3
  vib:i = p4 * 0.00025           // Determines amount of pitch change/vibrato/
  // chorusing. A value of 1 gives moderately thick
  // chorusing, without excessive vibrato. Vary this
  // according to taste.

  // Simulates the first of two 3-phase LFOs that were used
  // in the ensemble sections. Each LFO had three outputs,
  // seperated by 120 degrees. This first LFO provides a
  // slow flanging component to the sound, and helps to
  // prevent unpleasant phase cancellations of the faster vibrato
  // component provided by the second LFO.
  timea:k = oscili:k(4, 0.33, 18)
  timeb:k = oscili:k(4, 0.33, 18, 0.333)
  timec:k = oscili:k(4, 0.33, 18, 0.667)

  // Simulates the second 3-phase LFO. This LFO provides
  // a vibrato component to the sound. Note that the amplitude
  // of this LFO is 1/4th the amplitude of the slower LFO.
  timed:k = oscili:k(1, 5.5, 18)
  timee:k = oscili:k(1, 5.5, 18, 0.333)
  timef:k = oscili:k(1, 5.5, 18, 0.667)

  // The outputs of the 2 LFOs are combines, so that the 0
  // degree component of the slow LFO is combined with the
  // 0 degree component of the fast LFO, the 120 degree
  // component of the slow LFO is combined with the 120
  // degree component of the fast LFO, and the 240 degree
  // component of the slow LFO is combined with the 240
  // degree component of the fast LFO. Each of the summed
  // LFO signals is scaled by ivib.
  time1:k = (timea + timed) * vib
  time2:k = (timeb + timee) * vib
  time3:k = (timec + timef) * vib

  // Each of the summed & scaled LFO signals is used to
  // modulate a deltapi delay line. This results in
  // three parallel signals, each with a small amount of
  // vibrato and pitch warble.
  dummy:a delayr 0.030
  sig1:a = deltap3(time1 + 0.012)
  sig2:a = deltap3(time2 + 0.012)
  sig3:a = deltap3(time3 + 0.012)
  delayw gsig2

  // The delay line outputs are mixed together, resulting
  // in a signal with complex phase, timbral and pitch
  // shifts. Unlike most flangers or chorus generators, the
  // dry input signal is NOT mixed in with the outputs of
  // the delay lines. This results in a more animated signal,
  // with multiple layers of "through-zero" flanging, and
  // less of the characteristic comb-filter sound of normal
  // flangers and choruses.
  aout:a = (sig1 + sig2 + sig3) * 0.33

  // kphs and kcoeff make up the modulation signal for the
  // phaser. The phaser coefficient must be in the range of
  // 1 < kcoeff < 1. For phase shifting purposes, the more
  // interesting effects occur in the range -1 < kcoeff < 0.
  // The modulating waveform uses an inverted half-sine
  // (ranging from -1 to 0) as a table, which results in
  // a nice phasing sweep.
  kphs:k = oscili:k(0.69, 0.1, 19, 0.25)
  coeff:k = kphs - 0.3

  // Input to the phaser is the output of the delay lines,
  // plus feedback from the output of the phaser. Feedback
  // results in increased depth of the notch frequencies,
  // making a more pronounced "sweeping" sound.
  ain:a = aout + feed

  // Each allpass stage takes the form
  // Output = (coeff * Input) + PreviousInput - (coeff * PreviousOutput)
  // The allpass section consists of 6 of these stages in series,
  // with each stage sharing the same coefficient. You can easily
  // extend these by cutting and pasting. In my original orchestra,
  // I used a unit generator of my own construction, allpassn, for
  // the phase shifting. allpassn includes n stages of allpass filters
  // in series, all sharing the same coefficient, with feedback amount
  // variable. I will soon send this ugen to John ffitch, as it is
  // nice to have this in a ugen so that the kr can be at a value different
  // from sr.
  ax1:a = delay1(ain)
  ay1 = coeff * ain + ax1 - coeff * ay1
  ax2:a = delay1(ay1)
  ay2 = coeff * ay1 + ax2 - coeff * ay2
  ax3:a = delay1(ay2)
  ay3 = coeff * ay2 + ax3 - coeff * ay3
  ax4:a = delay1(ay3)
  ay4 = coeff * ay3 + ax4 - coeff * ay4
  ax5:a = delay1(ay4)
  ay5 = coeff * ay4 + ax5 - coeff * ay5
  ax6:a = delay1(ay5)
  ay6 = coeff * ay5 + ax6 - coeff * ay6

  // Feedback to phaser. Increase the constant for a more
  // pronounced effect. Feedback gain values outside of
  // the range -1 < g < 1 may result in oscillation, overflow,
  // and other nasty things.
  feed = 0.5 * ay6

  // The output of the allpass filter series is summed with
  // the input to the allpass filter series, to produce an
  // output signal with 3 notches in it. As kcoeff is swept,
  // the notches move in frequency, producing the classic
  // "phaser" effect. The output is also scaled by 1/2 to
  // keep the output level roughly the same as the input level.
  out2:a = (aout + ay6) * 0.5

  // The output of the phase shifting section is sent via
  // a global variable to instr 99 (reverberation).

  ga1 = ga1 + 0.37 * out2

  // Phaser output sent to main outputs. If you want to
  // use the straight ensemble output (with no allpass
  // phase shifting), replace aout2 with aout in the line
  // below, as well as in the ga2... line above.
  outs aout, aout

  gsig2 = 0

endin

// 8 delay line FDN reverb, with feedback matrix based upon
// physical modeling scattering junction of 8 lossless waveguides
// of equal characteristic impedance. Based on Julius O. Smith III,
// "A New Approach to Digital Reverberation using Closed Waveguide
// Networks," Proceedings of the International Computer Music
// Conference 1985, p. 47-53 (also available as a seperate
// publication from CCRMA), as well as some more recent papers by
// Smith and others.
// Coded by Sean Costello, October 1999

instr 99

  // Note: ga1 is the global input to the reverb.

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0

  // Delay times chosen to be prime numbers.
  // Works with sr=44100 ONLY. If you wish to
  // use a different delay time, find some new
  // prime numbers that will give roughly the
  // same delay times for the new sampling rate.
  // Or adjust to taste.
  idel1:i = (2473.000 / sr)
  idel2:i = (2767.000 / sr)
  idel3:i = (3217.000 / sr)
  idel4:i = (3557.000 / sr)
  idel5:i = (3907.000 / sr)
  idel6:i = (4127.000 / sr)
  idel7:i = (2143.000 / sr)
  idel8:i = (1933.000 / sr)

  igain:i = p4                   // gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  pitchmod:i = p5                // amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  itone:i = p6                   // Cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.
  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)
  k5:k = randi:k(0.001, 2.341, 0.63)
  k6:k = randi:k(0.0011, 1.897, 0.7)
  k7:k = randi:k(0.0017, 0.891, 0.9)
  k8:k = randi:k(0.0006, 3.221, 0.44)

  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.
  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)

  dum1:a delayr 1
  adel1:a = deltapi(idel1 + k1 * pitchmod)
  delayw ga1 + apj - filt1

  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * pitchmod)
  delayw ga1 + apj - filt2

  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * pitchmod)
  delayw ga1 + apj - filt3

  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * pitchmod)
  delayw ga1 + apj - filt4

  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * pitchmod)
  delayw ga1 + apj - filt5

  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * pitchmod)
  delayw ga1 + apj - filt6

  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * pitchmod)
  delayw ga1 + apj - filt7

  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * pitchmod)
  delayw ga1 + apj - filt8

  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * igain, itone)
  filt2 = tone(adel2 * igain, itone)
  filt3 = tone(adel3 * igain, itone)
  filt4 = tone(adel4 * igain, itone)
  filt5 = tone(adel5 * igain, itone)
  filt6 = tone(adel6 * igain, itone)
  filt7 = tone(adel7 * igain, itone)
  filt8 = tone(adel8 * igain, itone)

  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.
  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)
  outs out1, out2

  ga1 = 0

endin
</CsInstruments>
<CsScore>
// test score for DX7 alg 16 orc
//        (imitates the GONG    1  voice...sort of)
// DX72Csound by Jeff Harrington
// After Models by Russell Pinkston
// Thanks to T. Suzuki of Yamaha Corp. for the DX7 frequency tables
// operator fpoutput level to amp scale function (data from Chowning/Bristow)
// rate scaling function
// eg rate rise function for lvl change between 0 and 99 (data from Opcode)
f 4 0 128 -7 38 5 22.8 5 12 5 7.5 5 4.8 5 2.7 5 1.8 5 1.3 8 .737 3 .615 3 .505 3 .409 3 .321 6 .080
    6 .055 2 .032 3 .024 3 .018 3 .014 3 .011 3 .008 3 .008 3 .007 3 .005 3 .003 32 .003
// eg rate rise percentage function
// eg rate decay function for lvl change between 0 and 99
f 6 0 128 -7 318 4 181 5 115 5 63 5 39.7 5 20 5 11.2 5 7 8 5.66 3 3.98 6 1.99 3 1.34 3 .99 3 .71 5
    .41 3 .15 3 .081 3 .068 3 .047 3 .037 3 .025 3 .02 3 .013 3 .008 36 .008
// eg rate decay percentage function
// eg level to peak deviation mapping function (index in radians = Index / 2PI)
// velocity to amp factor mapping function (rough guess)
// velocity sensitivity scaling function
// feedback scaling function

t 0 20
i 1.1 0   10      8.00 89 0 89 0 35 12 13 14 15 16 17 2 .305 3 8 4 6 10 9 11 5
i 1.2 1.5 10      8.07 94
i 1.3 5   10      9.00 92
i 1.4 6.5 6.83333 8.05 89

i 1.31 7.5 5.83333 8.301 44

i 1.21 3  10      8.101 44
i 1.22 6  7.33333 8.102 52
i 1.23 9  4.33333 8.103 50
i 1.24 12 1.33333 8.104 52

i 98 0 13.3333 .6
i 99 0 13.3333 .98 .8 20000

e
</CsScore>
</CsoundSynthesizer>
