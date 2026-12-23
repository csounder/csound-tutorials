<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-bdrum5-modern.csd: Overdriven Kick with Limiter
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab5@global:i = ftgen(5, 0, 1024, -8, 1, 256, 1, 256, .5, 128, .3, 128, .1, 256, .1)

// kick drum
// coded by hans mikelson august 25, 1999
zakinit 50, 50                                            // may need this later

// kick drum 2
instr 11
  setksmps 1

  dur:i = p3                                              // duration
  amp:i = p4                                              // amplitude
  acc:i = p5                                              // accent
  rez:i = p6                                              // resonance
  iod:i = p7                                              // overdrive
  lowf:i = p8                                             // low frequency

  fenv:k = linseg:k(1000 * acc, 0.02, 180, 0.04, 120, dur - 0.06, lowf) // freq envelope
  aenv:k = expseg:k(0.1, 0.001, 1, 0.02, 1, 0.04, 0.7, dur - 0.062, 0.7) // amp envelope
  dclck:k = linseg:k(0, 0.002, 1, dur - 0.042, 1, 0.04, 0) // declick
  sig:a = rand:a(2)                                       // random number

  flt:a = rezzy(sig, fenv, rez * 40)                      // filter

  out1:a = flt * aenv * 3 * iod / acc                     // scale the sound

  krms:k = rms(out1, 1000)                                // limiter, get RMS
  lim:k = table3:k(krms * 0.5, 5, 1)                      // get limiting value
  aout:a = out1 * lim * amp * dclck / sqrt(iod) * 1.3     // scale again and ouput

  outs aout, aout                                         // output the sound

endin
</CsInstruments>
<CsScore>
// a 0 0 5.68
//   Sta Dur Amp  Accent Q   Overdrive LowFqc
i 11 0.0 .18 .916 1      1   2         60
i 11 0.5 .   .    .      <   2.5       .
i 11 1.0 .   .    .      <   2         .
i 11 1.5 .   .    .      1.5 3         .

i 11 2.0 .18 .916 1 1   2   60
i 11 2.5 .   .    . <   2.5 .
i 11 3.0 .   .    . <   2   .
i 11 3.5 .   .    . 1.5 3   .

i 11 4.0 .18 .916 1 1   2   60
i 11 4.5 .   .    . <   2.5 .
i 11 5.0 .   .    . <   2   .
i 11 5.5 .   .    . 1.5 3   .

i 11 6.0  .18 .916 1 1   2   60
i 11 6.5  .   .    . <   2.5 .
i 11 7.0  .   .    . <   2   .
i 11 7.5  .   .    . <   2   .
i 11 7.75 .25 .    . 1.5 3   .
</CsScore>
</CsoundSynthesizer>
