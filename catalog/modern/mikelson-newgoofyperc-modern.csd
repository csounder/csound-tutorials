<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-newgoofyperc-modern.csd: Goofy Percussion
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)

// orc
// Percussion
instr 18

  dur:i = p3                           // Duration
  amp:i = p4                           // Amplitude
  fqc:i = cpspch(p5)                   // Pitch to frequency
  panl:i = sqrt(p6)                    // Pan left
  panr:i = sqrt(1 - p6)                // Pan right
  itime:i = p7                         // Reverb time
  fdbk:i = p8                          // Feedback level
  decay:i = p9                         // Impulse decay time
  sweep:i = p10                        // Delay sweep
  iq:i = p11                           // Resonance/Q

  del:a init 0

  dclck:k = linseg:k(1, dur - 0.002, 1, 0.002, 0) // Declick envelope
  clk:k = linseg:k(1, decay, 0, dur - decay, 0) // Generate a click
  ktime:k = expseg:k(itime, dur, itime * sweep)

  nois:a = rand:a(clk)                 // Genrate impulse
  sig:a = rezzy(nois * 5, fqc, iq, 1)  // High pass rezzy

  del = vdelay3((sig + del) * fdbk, ktime * 1000, 1000)

  aout:a = (del + sig) * amp * dclck
  outs aout * panl, aout * panr        // Output the sound

endin
</CsInstruments>
<CsScore>
// Percussion 1
//   Sta   Dur Amp  Pitch Pan DelTime FdBack Decay DelaySweep Q
i 18 1.375 .2  .488 9.00  .2  0.02    .7     .01   .5         20
i 18 2.625 .2  .427 9.00  .8  0.02    .8     .01   .4         10
i 18 3.375 .2  .488 9.00  .2  0.02    .7     .01   .5         20
i 18 3.625 .2  .427 9.00  .8  0.02    .8     .01   .4         10
i 18 5.375 .2  .488 9.00  .2  0.02    .7     .01   .5         20
i 18 6.625 .2  .427 9.00  .8  0.02    .8     .01   .4         10
i 18 7.375 .2  .488 9.00  .2  0.02    .7     .01   .5         20
//i18 7.625 .2  12000 9.00 .8 0.02 .8 .01 .4 10
i 18  7.750 .25 0     9.00 .8 0.02 .8 .01 .4 10

// Perc sound 2
i 18 0.125 .2 .763 8.00 .4 0.1 .2 .05 .8 10
i 18 1.125 .2 1.07 8.00 .4 0.1 .2 .05 .8 60
i 18 2.125 .2 .763 8.00 .4 0.1 .2 .05 .8 10
i 18 3.125 .2 1.07 8.00 .4 0.1 .2 .05 .8 60
i 18 4.125 .2 .763 8.00 .4 0.1 .2 .05 .8 10
i 18 5.125 .2 1.07 8.00 .4 0.1 .2 .05 .8 60
i 18 6.125 .2 .763 8.00 .4 0.1 .2 .05 .8 10
i 18 7.125 .2 1.07 8.00 .4 0.1 .2 .05 .8 60

// Perc sound 3
i 18 0.875 .4 .458 10.00 .0 0.04 .7 .02 2   5
i 18 2.875 .4 .458 10.00 .0 0.04 .7 .02 1.8 10
i 18 4.875 .4 .458 10.00 .0 0.04 .7 .02 2   20
i 18 6.875 .4 .458 10.00 .0 0.04 .7 .02 2.2 10

// Perc sound 4
i 18 5.625 .25 .61 8.07 .4 0.18 .7 .01 .1 10
i 18 7.626 .25 .58 8.07 .6 0.18 .7 .01 .1 10
</CsScore>
</CsoundSynthesizer>
