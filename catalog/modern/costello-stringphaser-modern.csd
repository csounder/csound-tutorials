<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// costello-stringphaser-modern.csd: String Ensemble with Phase Shifter
// Sean Costello. From The Csound Catalog: University of Washington, students of Richard Karpen. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE WAVE FOR DELAY LINE MODULATION
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, .25)  // COSINE WAVE FOR GBUZZ
Tab3@global:i = ftgen(3, 0, 16384, 9, .5, -1, 0)  // INVERTED HALF-SINE FOR PHASER MODULATION

// stRINGPHASER.ORC
// by sean costello, august 23-26, 1999
// this orchestra is a digital recreation of the old analog "string
// ensemble." a string ensemble was an attempt to create a reasonably
// full string section sound, with full polyphony, using the limited
// technology available in the early 1970's. in this orchestra,
// the string ensemble section is followed by a 6-stage phase shifter
// (a digital recreation of a common 1970's analog effect), and is
// sent into a fdn (feedback delay network) reverb, based upon the
// work of stautner and puckette.

// global variables initialization

gsig2@global:a init 0          // global variable to send pulse waves to ensemble section
ga2@global:a init 0            // global variable to send output of ensemble to reverb

instr 19                       // used to generate simple sawtooth-like waveforms, with
  // ar-type envelopes. these are sent to the ensemble
  // section to produce the string animation. as the
  // ensemble/phaser/reverb section has a fixed level of
  // computational overhead (since these are global
  // processors), the polyphony can be raised to large
  // numbers of simultaneous notes without significantly
  // increasing the computational load.

  dur:i = p3
  amp:i = p4
  freq:i = cpspch(p5)
  harms:i = (sr * 0.4) / freq  // limits number of harmonics in bandlimited
  // pulse waveform

  // asig is a simple sawtooth-like waveform, similar to the waveforms
  // that would have been created by the divide-down circuitry &
  // waveshapers in the old string ensembles.
  sig:a = gbuzz(1, freq, harms, 1, 0.9, 2)

  // the amplitude envelope is a simulation of a simple ar envelope, to
  // fade the note in and out. not "realistic" from the standpoint of
  // an acoustic instrument, but very close to the simple envelopes
  // of the solina/arp string ensemble/etc.
  env:k = linseg:k(0, 1, amp, dur - 2, amp, 1, 0)

  // the output is scaled somewhat. note that mixing multiple notes does
  // not result in a linear increase of amplitude. the gbuzz waveform
  // must have a very large peak per period, with the majority of
  // the period being fairly low level.
  aout:a = env * sig * 0.45

  // the output of instr 19 is sent to the "ensemble" chorusing
  // section. none of the dry signal will be heard in the output.
  gsig2 = gsig2 + aout

  // if you want to hear the straight waveform being used, comment
  // out the line above for GASIG2, and uncomment the following line.
  // outs          aout, aout

endin

instr 22                       // ensemble section. takes static sawtooth waves,
  // and produces an animated flanged/chorused/vibratoed
  // output. the phase shifter follows the output
  // of the ensemble.

  // initialization of feedback variables for allpass filters.
  ay1:a init 0
  ay2:a init 0
  ay3:a init 0
  ay4:a init 0
  ay5:a init 0
  ay6:a init 0

  // initialization of variable for phaser feedback.
  feed:a init 0

  dur:i = p3
  vib:i = p4 * 0.00025         // determines amount of pitch change/vibrato/
  // chorusing. a value of 1 gives moderately thick
  // chorusing, without excessive vibrato. vary this
  // according to taste.

  // simulates the first of two 3-phase lfos that were used
  // in the ensemble sections. each LFO had three outputs,
  // seperated by 120 degrees. this first LFO provides a
  // slow flanging component to the sound, and helps to
  // prevent unpleasant phase cancellations of the faster vibrato
  // component provided by the second LFO.
  timea:k = oscili:k(4, 0.33, 1)
  timeb:k = oscili:k(4, 0.33, 1, 0.333)
  timec:k = oscili:k(4, 0.33, 1, 0.667)

  // simulates the second 3-phase LFO. this LFO provides
  // a vibrato component to the sound. note that the amplitude
  // of this LFO is 1/4th the amplitude of the slower LFO.
  timed:k = oscili:k(1, 5.5, 1)
  timee:k = oscili:k(1, 5.5, 1, 0.333)
  timef:k = oscili:k(1, 5.5, 1, 0.667)

  // the outputs of the 2 lfos are combines, so that the 0
  // degree component of the slow LFO is combined with the
  // 0 degree component of the fast LFO, the 120 degree
  // component of the slow LFO is combined with the 120
  // degree component of the fast LFO, and the 240 degree
  // component of the slow LFO is combined with the 240
  // degree component of the fast LFO. each of the summed
  // LFO signals is scaled by ivib.
  time1:k = (timea + timed) * vib
  time2:k = (timeb + timee) * vib
  time3:k = (timec + timef) * vib

  // each of the summed & scaled LFO signals is used to
  // modulate a deltapi delay line. this results in
  // three parallel signals, each with a small amount of
  // vibrato and pitch warble.
  dummy:a delayr 0.030
  sig1:a = deltapi(time1 + 0.012)
  sig2:a = deltapi(time2 + 0.012)
  sig3:a = deltapi(time3 + 0.012)
  delayw gsig2

  // the delay line outputs are mixed together, resulting
  // in a signal with complex phase, timbral and pitch
  // shifts. unlike most flangers or chorus generators, the
  // dry input signal is not mixed in with the outputs of
  // the delay lines. this results in a more animated signal,
  // with multiple layers of "through-zero" flanging, and
  // less of the characteristic comb-filter sound of normal
  // flangers and choruses.
  aout:a = (sig1 + sig2 + sig3) * 0.33

  // kphs and kcoeff make up the modulation signal for the
  // phaser. the phaser coefficient must be in the range of
  // 1 < kcoeff < 1. for phase shifting purposes, the more
  // interesting effects occur in the range -1 < kcoeff < 0.
  // the modulating waveform uses an inverted half-sine
  // (ranging from -1 to 0) as a table, which results in
  // a nice phasing sweep.
  kphs:k = oscili:k(0.69, 0.1, 3, 0.25)
  coeff:k = kphs - 0.3

  // input to the phaser is the output of the delay lines,
  // plus feedback from the output of the phaser. feedback
  // results in increased depth of the notch frequencies,
  // making a more pronounced "sweeping" sound.
  ain:a = aout + feed

  // each allpass stage takes the form
  // Output       =         (coeff * Input) + PreviousInput - (coeff * PreviousOutput)
  // the allpass section consists of 6 of these stages in series,
  // with each stage sharing the same coefficient. you can easily
  // extend these by cutting and pasting. in my original orchestra,
  // i used a unit generator of my own construction, allpassn, for
  // the phase shifting. allpassn includes n stages of allpass filters
  // in series, all sharing the same coefficient, with feedback amount
  // variable. i will soon send this ugen to john ffitch, as it is
  // nice to have this in a ugen so that the KR can be at a value different
  // from SR.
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

  // feedback to phaser. increase the constant for a more
  // pronounced effect. feedback gain values outside of
  // the range -1 < g < 1 may result in oscillation, overflow,
  // and other nasty things.
  feed = 0.5 * ay6

  // the output of the allpass filter series is summed with
  // the input to the allpass filter series, to produce an
  // output signal with 3 notches in it. as kcoeff is swept,
  // the notches move in frequency, producing the classic
  // "phaser" effect. the output is also scaled by 1/2 to
  // keep the output level roughly the same as the input level.
  out2:a = (aout + ay6) * 0.5

  // the output of the phase shifting section is sent via
  // a global variable to instr 99 (reverberation).
  ga2 = ga2 + 0.37 * out2

  // phaser output sent to main outputs. if you want to
  // use the straight ensemble output (with no allpass
  // phase shifting), replace AOUT2 with aout in the line
  // below, as well as in the GA2... line above.
  outs out2, out2

  gsig2 = 0

endin

instr 99                       // simple implementation of feedback delay network (fdn)
  // reverb, as described by john stautner and miller
  // puckette, "designing multi-channel reverberators,"
  // computer music journal, vol. 6, no. 1, spring 1982,
  // p.52-65. this version sticks to implementing the
  // basic fdn structure, and leaves out most of the
  // fir multitap delay lines and filtering used for
  // the early reflections. for sounds with non-percussive
  // attacks, this simple implementation works great.

  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0

  igain:i = p4 * 0.70710678117 // gain of reverb
  pitchmod:i = p5              // amount of random pitch mod, between 0 and 1
  delaytime:i = p6             // controls overall length of delay lines
  filt:i = p7                  // controls cutoff of lowpass filters at
  // outputs of delay lines
  freq:i = p8                  // controls frequency of random noise

  kgain:k = linseg:k(0.94, 66, 0.94, 2, 1, p3 - 68, 1)
  k1:k = randi:k(0.001, 3.1 * freq, 0.06)
  k2:k = randi:k(0.0011, 3.5 * freq, 0.9)
  k3:k = randi:k(0.0017, 1.11 * freq, 0.7)
  k4:k = randi:k(0.0006, 3.973 * freq, 0.3)

  tap:a = multitap(ga2, 0.00043, 0.0215, 0.00268, 0.0298, 0.00485, 0.0572, 0.00595, 0.0708, 0.00741, 0.0797, 0.0142, 0.134, 0.0217, 0.181, 0.0272, 0.192, 0.0379, 0.346, 0.0841, 0.504)

  dum1:a delayr 0.072
  del1:a = deltapi(0.0663 * delaytime + k1 * pitchmod)
  delayw ga2 + filt2 + filt3

  dum2:a delayr 0.082
  del2:a = deltapi(0.0753 * delaytime + k2 * pitchmod)
  delayw ga2 - filt1 - filt4

  dum3:a delayr 0.095
  del3:a = deltapi(0.0882 * delaytime + k3 * pitchmod)
  delayw ga2 + filt1 - filt4

  dum4:a delayr 0.11
  del4:a = deltapi(0.0971 * delaytime + k4 * pitchmod)
  delayw ga2 + filt2 - filt3

  filt1 = tone(del1 * igain, filt)
  filt2 = tone(del2 * igain, filt)
  filt3 = tone(del3 * igain, filt)
  filt4 = tone(del4 * igain, filt)

  outs filt1 + filt2 + tap, filt4 + filt3 + tap

  ga2 = 0

endin
</CsInstruments>
<CsScore>
// stringphaser.sco

// Global instrument for ensemble/phaser effect. p4 sets amount
// OF PITCH CHANGE IN CHORUSING.
i 22 0 20 1.5

// GLOBAL INSTRUMENT FOR REVERB.
i 99 0 24 .93 1.2 1 7000 1

// INDIVIDUAL NOTES.
i 19 0  5  .0916 6.07
i 19 0  5  .0916 5.07
i 19 0  5  .0916 8.07
i 19 0  5  .0916 8.10
i 19 0  5  .0916 9.02
i 19 4  5  .0916 6.05
i 19 4  5  .0916 5.05
i 19 4  5  .0916 8.05
i 19 4  5  .0916 8.08
i 19 4  5  .0916 9.00
i 19 8  5  .0916 6.00
i 19 8  5  .0916 5.00
i 19 8  11 .0916 8.00
i 19 8  5  .0916 8.03
i 19 8  5  .0916 8.07
i 19 12 8  .0916 6.02
i 19 12 8  .0916 5.02
i 19 12 8  .0916 8.06
i 19 12 8  .0916 8.09
e
</CsScore>
</CsoundSynthesizer>
