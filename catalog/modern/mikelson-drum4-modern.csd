<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-drum4-modern.csd: Noise Kick through a Moog Filter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, -8, 1, 256, 1, 256, .7, 256, .1, 256, .01)  // COMPRESSION/LIMITING CURVE

// orc
// kick drum
// coded by hans mikelson august 25, 1999
zakinit 50, 50                                            // may need this later

// kick drum 1
instr 10

  dur:i = p3                                              // Duration
  amp:i = p4                                              // Amplitude
  acc:i = p5                                              // Accent
  rez:i = p6                                              // Resonance

  fenv:k = expseg:k(1500 * acc, 0.04, 200, 0.04, 120, dur - 0.04, 40) // freq envelope
  renv:k = expseg:k(0.7, dur, 1)                          // q envelope
  aenv:k = expseg:k(0.1, 0.001, 1, 0.02, 1, 0.04, 0.7, dur - 0.062, 0.7) // amp envelope
  dclck:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // declick
  sig:a = rand:a(2)                                       // random number
  // i use rand 2 to rely on moogvcf built in limiter

  flt:a = moogvcf(sig, fenv, rez * renv)                  // moog filter

  out1:a = flt * aenv * 3                                 // scale the sound

  krms:k = rms(out1, 1000)                                // limiter, get RMS
  lim:k = table3:k(krms * 0.5, 5, 1)                      // get limiting value
  aout:a = out1 * lim * amp * dclck                       // scale again and ouput

  outs aout, aout                                         // output the sound

endin
</CsInstruments>
<CsScore>
// SCO

//   Sta Dur Amp  Accent Q
i 10 0.0 .18 .586 1      1.2
i 10 0.5 .   .    .8     1.5
i 10 1.0 .   .    .5     1.8
i 10 1.5 .   .    .4     2.2

i 10 2.0  .18 .586 1  1.2
i 10 2.5  .   .    .8 1.5
i 10 3.0  .   .    .5 1.8
i 10 3.75 .   .    .4 2.2
i 10 3.5  .   .    .4 2.2

i 10 4.0 .18 .586 1  1.2
i 10 4.5 .   .    .8 1.5
i 10 5.0 .   .    .5 1.8
i 10 5.5 .   .    .4 2.2

i 10 6.0  .18 .586 1  1.2
i 10 6.5  .   .    .8 1.5
i 10 7.0  .   .    .5 1.8
i 10 7.75 .   .    .4 2.2
i 10 7.5  .   .    .4 2.2
</CsScore>
</CsoundSynthesizer>
