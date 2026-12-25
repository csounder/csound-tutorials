<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-tape-not-tape-modern.csd: Not Tape
// Alexander Tape. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr   =   44100
// kr   =   441

gcmb@global:a init 0
gchr@global:a init 0
gphs@global:a init 0
grvbsml@global:a init 0
grvblrg@global:a init 0

instr 1  // snare drum
  amp:i = p4
  rvblrgsnd:i = p5
  phssnd:i = p6
  a1:a = rand:a(amp)
  env:a = expseg:a(1, p3, 0.001)
  outs (a1 * env) * 0.47, (a1 * env) * 0.47
  grvblrg = grvblrg + (a1 * rvblrgsnd)
  gphs = gphs + (a1 * phssnd)
endin

instr 2  // kick drum
  gsine@global:i = ftgen(0, 0, 4096, 10, 1)
  rvbsmlsnd:i = p5
  drop:k = linseg:k(120, 0.2, 40)
  env:k = expseg:k(1, 0.6, 0.0001)
  arand:a = rand:a(0.05)
  clik:k = linseg:k(1, 0.004, 1, 0, 0)
  a1:a = oscil:a(p4, drop, gsine)
  aOut:a = (a1 + (arand * clik)) * env
  outs aOut * 0.47, aOut * 0.47
  grvbsml = grvbsml + (aOut * rvbsmlsnd)
endin

instr 3  // FM Synth (Chords)
  gsin@global:i = ftgen(0, 0, 16384, 10, 1)
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  mod:k = p6
  ndxst:i = p7
  ndxnd:i = p8
  cmbsnd:i = p9
  rvblrgsnd:i = p10
  ndx:k = linseg:k(ndxst, dur, ndxnd)
  env:k = expseg:k(1, dur, 0.001)
  sig:a = foscil(amp, frq, 1, mod, ndx, gsin)
  outs (sig * env) * 0.47, (sig * env) * 0.47
  gcmb = gcmb + ((sig * env) * cmbsnd)
  grvblrg = grvblrg + ((sig * env) * rvblrgsnd)
endin

instr 4  // Bass
  gpulse@global:i = ftgen(0, 0, 2048, 10, 1, 0.8, 0.7, 0.6, 0.5, 0.4, 0.3, 0.2, 0.1)
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  env:k = adsr:k(0.2, 0.1, 1 / dur, 0)
  sig:a = oscil:a(amp * env, frq, gpulse)
  filt1:a = butterlp(sig, 2000)
  filt2:a = butterlp(filt1, 500)
  filt3:a = butterlp(filt2, 250)
  outs filt3 * 0.47, filt3 * 0.47

endin

instr 5  // Lead
  gsin = ftgen(0, 0, 1024, 10, 1)
  gifn@global:i = ftgen(0, 0, 257, 9, 0.5, 1, 270)
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  cmbsnd:i = p6
  rvblrgsnd:i = p7
  env:k = adsr:k(0.0001, 1, 0.01, 0.001)
  sig:a = pluck(amp, frq, frq, gsin, 1)
  dist:a = distort(sig, 0.5, gifn)
  outs dist * 0.47, dist * 0.47
  gcmb = gcmb + (dist * cmbsnd)
  grvblrg = grvblrg + (dist * rvblrgsnd)
endin

instr 96
  gcmb init 0
  denorm gcmb
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outs (acomb * env) * 0.47, (acomb * env) * 0.47
  clear gcmb
endin

instr 97
  gphs init 0
  denorm gphs
  aphs:a = phaser1(gphs, 10000, 4, 0.5)
  outs aphs * 0.47, aphs * 0.47
  clear gphs
endin

instr 98
  grvbsml init 0
  denorm grvbsml
  dur:i = p3
  outL:a, outR:a reverbsc grvbsml, grvbsml, 0.6, 12000
  outs outL * 0.47, outR * 0.47
  clear grvbsml
endin

instr 99
  grvblrg init 0
  denorm grvblrg
  dur:i = p3
  outL:a, outR:a reverbsc grvblrg, grvblrg, 0.8, 20000
  outs outL * 0.47, outR * 0.47
  clear grvblrg
endin
</CsInstruments>
<CsScore>
t 0 100
// a 0 0 32
// GLOBAL INSTRUMENTS
i 96 0 86 2 .125
i 97 0 86
i 98 0 86
i 99 0 86

// Track 1: Snare Drum
i 1 2     .2   .5 .05 0
i 1 6     .2   .5 .05 .
i 1 10    .2   .5 .05 .
i 1 14    .2   .5 .05 .
i 1 14.25 .2   .3 .01 .
i 1 14.5  .2   .3 .01 .
i 1 14.75 .2   .3 .01 .
i 1 15    .125 .3 .01 0
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 .4
i 1 18    .2   .5 .05 0
i 1 22    .2   .5 .05 .
i 1 26    .2   .5 .05 .
i 1 30    .2   .5 .05 .
i 1 30.25 .2   .3 .01 .
i 1 30.5  .2   .3 .01 .
i 1 30.75 .2   .3 .01 .
i 1 31    .125 .3 .01 .8
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 0
i 1 34    .2   .5 .05 0
i 1 38    .2   .5 .05 .
i 1 42    .2   .5 .05 .
i 1 46    .2   .5 .05 .
i 1 46.25 .2   .3 .01 .
i 1 46.5  .2   .3 .01 .
i 1 46.75 .2   .3 .01 .
i 1 47    .125 .3 .01 0
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 .4
i 1 50    .2   .5 .05 0
i 1 54    .2   .5 .05 .
i 1 58    .2   .5 .05 .
i 1 62    .2   .5 .05 .
i 1 62.25 .2   .3 .01 .
i 1 62.5  .2   .3 .01 .
i 1 62.75 .2   .3 .01 .
i 1 63    .125 .3 .01 .8
i 1 +     .125 .5 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 <
i 1 +     .125 .3 .01 0
i 1 66    .2   .5 .05 0
i 1 70    .2   .5 .15 .
i 1 74    .2   .5 .15 .
i 1 78    .2   .5 .25 .
i 1 78.25 .2   .3 .3  .
i 1 78.5  .2   .3 .31 .
i 1 78.75 .2   .3 .41 .
i 1 79    .125 .3 .51 0
i 1 +     .125 .5 .55 <
i 1 +     .125 .3 .61 <
i 1 +     .125 .3 .61 <
i 1 +     .125 .3 .71 <
i 1 +     .125 .3 .81 <
i 1 +     .125 .3 .91 <
i 1 +     .125 .3 .99 .4
//  Track 2: Bass Drum
i 2 0     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 4     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 8     .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 12    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 16    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 20    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 24    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 28    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 32    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 36    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 40    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 44    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 48    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 52    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 56    .5 .6   .2
i 2 +     .5 .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 60    1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 +     1  .6   .2
i 2 64    1  .6   .2
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 68    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 72    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 76    1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   <
i 2 +     1  .6   1

// Track 3: FM Chords
//ins strt dur amp frq  mod indxs indxe icmbsnd irvblrg
i 3   0    4   .2  7.00 2   0     8     .4      .02
i .   .    .   .   7.07 4   0     8     .4      .02
i .   .    .   .   7.11 2   0     8     .4      .02
i .   .    .   .   8.04 4   0     8     .4      .
i .   4    .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   8    .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   12   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   16   4   .2  7.00 2   0     8     .4      .
i .   .    .   .   7.07 4   0     8     .4      .
i .   .    .   .   7.11 2   0     8     .4      .
i .   .    .   .   8.04 4   0     8     .4      .
i .   20   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   24   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   28   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   32   4   .2  7.00 2   0     8     .4      .02
i .   .    .   .   7.07 4   0     8     .4      .02
i .   .    .   .   7.11 2   0     8     .4      .02
i .   .    .   .   8.04 4   0     8     .4      .
i .   36   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   40   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   44   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
i 3   48   4   .2  7.00 2   0     8     .4      .
i .   .    .   .   7.07 4   0     8     .4      .
i .   .    .   .   7.11 2   0     8     .4      .
i .   .    .   .   8.04 4   0     8     .4      .
i .   52   .   .   7.00 2.5 0     6     .4      .
i .   .    .   .   7.05 3   0     6     .4      .
i .   .    .   .   7.09 3.5 0     6     .4      .
i .   .    .   .   8.04 4   0     6     .4      .
i .   56   .   .   7.02 3   0     7     .4      .
i .   .    .   .   7.09 3.5 0     7     .4      .
i .   .    .   .   8.00 4   0     7     .4      .
i .   .    .   .   8.04 2   0     7     .4      .
i .   60   .   .   7.01 2   0     4     .4      .
i .   .    .   .   7.08 3   0     4     .4      .
i .   .    .   .   8.00 4   0     4     .4      .
i .   .    .   .   8.03 5   0     4     .4      .
// Track 4: Bass
i 4 16 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 20 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 24 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 28 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
i 4 32 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 36 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 40 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 44 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
i 4 48 1 .2 6.00
i 4 +  1 .2 6.00
i 4 +  2 .2 6.00
i 4 52 1 .2 6.05
i 4 +  1 .2 6.05
i 4 +  2 .2 6.05
i 4 56 1 .2 6.02
i 4 +  1 .2 6.02
i 4 +  2 .2 6.02
i 4 60 1 .2 6.01
i 4 +  1 .2 6.01
i 4 +  2 .2 6.01
// Track 5: Lead
i 5 32 2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 8.05 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 9.00 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.05 .6 .3
i 5 +  1  .3 8.07 .6 .3
i 5 +  4  .3 8.05 .6 .3
i 5 +  2  .3 8.04 .6 .3
i 5 +  1  .3 8.02 .6 .3
i 5 +  1  .3 8.04 .6 .3
i 5 +  4  .3 8.00 .6 .3
i 5 64 .5 .4 8.04 .6 .5
i 5 68 .5 .4 8.05 .6 .5
i 5 72 .5 .4 8.11 .6 .7
i 5 76 .5 .4 9.00 .6 .8
</CsScore>
</CsoundSynthesizer>
