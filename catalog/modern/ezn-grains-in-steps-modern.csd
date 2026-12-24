<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-grains-in-steps-modern.csd: Granular Synthesis in Steps
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // Sine wave
Tab2@global:i = ftgen(2, 0, 65536, 20, 2)  // Hanning envelope
Tab3@global:i = ftgen(3, 0, 65536, 10, 1, .1, .2, .4, .1)  // Waveform 1
Tab4@global:i = ftgen(4, 0, 65536, 10, 1, 0, .1, .1)  // Waveform 2
Tab5@global:i = ftgen(5, 0, 65536, 10, 1, 0, 0, 0, 1)  // Waveform 3
Tab6@global:i = ftgen(6, 0, 262144, 1, "limit.wav", 0, 0, 0)  // 204164 samples
Tab10@global:i = ftgen(10, 0, 1024, -7, 1, 512, .5, 512, .1)
Tab11@global:i = ftgen(11, 0, 1024, -7, .1, 512, .2, 512, .1)
Tab12@global:i = ftgen(12, 0, 1024, -7, .1, 512, .2, 512, .1)
Tab13@global:i = ftgen(13, 0, 1024, -7, 1, 1024, 1)
Tab14@global:i = ftgen(14, 0, 1024, -7, 0, 1024, 0)
Tab20@global:i = ftgen(20, 0, 1024, -7, .015, 512, .05, 512, .023)
Tab21@global:i = ftgen(21, 0, 1024, -7, .01, 512, .1, 512, .01)
Tab22@global:i = ftgen(22, 0, 1024, -7, .005, 1024, .005)
Tab23@global:i = ftgen(23, 0, 1024, -7, .001, 1024, .001)
Tab24@global:i = ftgen(24, 0, 1024, -7, .05, 1024, .05)
Tab25@global:i = ftgen(25, 0, 1024, -7, .5, 1024, .5)
Tab26@global:i = ftgen(26, 0, 1024, -7, .001, 1024, .001)

// Granular Synthesis Instruments
// Coded by Hans Mikelson February 2000

// Simple Granular Synthesis Instrument
instr 1

  dur:i = p3              // Duration
  iamp:i = p4             // Amplitude
  fqc:i = cpspch(p5)      // Pitch to frequency
  aoff:i = p6             // Amplitude offset
  ipoff:i = p7            // Pitch offset
  dens:i = p8             // Density
  ifn:i = p9              // Function
  iri:i = p10             // Fade in time
  iro:i = p11             // Fade out time
  gdtab:i = p12           // Grain duration table
  wnd:i = 2               // Window function
  mxgdur:i = 1            // Maximum grain duration

  // Amplitude envelope for fading in and out
  kamp:k = linseg:k(0, iri * dur, 1, (1 - iri - iro) * dur, 1, iro * dur, 0)

  // Grain envelope
  grn:k = oscil:k(1, 1 / dur, gdtab) // Grain density envelope
  kpoff:k = oscil:k(fqc, 1 / dur, ipoff) // Pitch variation envelope

  // Amp, Pitch, Density, AmpOff, PitchOff, GrainDur,  Fn, Window, ImgDur, [Grnd]
  grnl:a = grain(iamp, fqc, dens, aoff, kpoff, grn, ifn, wnd, mxgdur)
  grnr:a = grain(iamp, fqc, dens, aoff, kpoff, grn, ifn, wnd, mxgdur)

  outl:a = grnl * kamp    // Scale and output the left
  outr:a = grnr * kamp    // and right signals
  outs outl, outr         // Output the result

endin

// Granular Synthesis Instrument 2
instr 2

  dur:i = p3              // Duration
  iamp:i = p4             // Amplitude
  ptch:i = p5             // Pitch
  aoff:i = p6             // Amplitude offset
  ipoff:i = p7            // Pitch offset
  dens:i = p8             // Density
  ifn:i = p9              // Waveform
  iri:i = p10             // Fade in time
  iro:i = p11             // Fade out time
  gdtab:i = p12           // Grain duration table
  wnd:i = 2               // Grain window function
  mxgdur:i = 1            // Maximum grain duration

  // Amplitude envelope to fade in and out
  kamp:k = linseg:k(0, iri * dur, 1, (1 - iri - iro) * dur, 1, iro * dur, 0)

  grn:k = oscil:k(1, 1 / dur, gdtab) // Grain duration envelope
  kpoff:k = oscil:k(ptch, 1 / dur, ipoff) // Pitch offset envelope
  i1:i = sr / ftlen(ifn)  // scaling to reflect sample rate and table length

  // Amp, Pitch,     Density, AmpOff, PitchOff, GrainDur, Fn,  Window, ImgDur, [Grnd]
  grnl:a = grain(iamp, ptch * i1, dens, aoff, kpoff, grn, ifn, wnd, mxgdur)
  grnr:a = grain(iamp, ptch * i1, dens, aoff, kpoff, grn, ifn, wnd, mxgdur)

  outl:a = grnl * kamp    // Scale left and right channels and output.
  outr:a = grnr * kamp
  outs outl, outr

endin
</CsInstruments>
<CsScore>
// Granular Synthesis Instruments
// Coded by Hans Mikelson February 2000

//  Sta Dur Amp  Pitch Arnd  PRnd Dense Fn RampIn RampOut GrainDur
i 1 0   1   .488 8.00  .000  13   10    1  .1     .1      20
i 1 +   1   .488 8.00  .000  13   20    1  .1     .1      22
i 1 .   1   .488 8.00  .000  13   80    1  .1     .1      23
i 1 .   1   .488 8.00  .0001 10   10    3  .1     .1      20
s

//  Sta Dur Amp   Pitch Arnd  PRnd Dense Fn RampIn RampOut GrainDur
i 1 0   15  .0488 8.00  .0001 10   400   3  .6     .3      20
i 1 12  16  .061  8.07  .0001 11   500   4  .3     .4      21
i 1 20  8   .061  9.00  .0001 10   300   5  .3     .5      20
i 1 26  3   .0427 10.00 .0001 11   350   3  .2     .3      20
i 1 28  4   .0488 10.03 .0001 12   400   4  .2     .5      21
i 1 30  6   .0427 10.05 .0001 11   450   3  .2     .5      21
i 1 28  10  .0488 7.00  .0001 10   500   4  .3     .4      20
i 1 36  2   .058  8.05  .0001 11   200   5  .3     .4      20
s

//    Sta  Dur  Amp    Pitch  Arnd   PRnd  Dense  Fn  RampIn  RampOut GrainDur
</CsScore>
</CsoundSynthesizer>
