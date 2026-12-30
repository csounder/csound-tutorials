<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-khosravi-partikkel-modern.csd: Partikkel
// Peiman Khosravi. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 65537, 10, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gchanMask@global:i = ftgen(0, 0, 16, -2, 0, 3, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0)
gwidow@global:i = ftgen(0, 0, 8192, -20, 6)
gmix@global:i = ftgen(0, 0, 8, -2, 0, 0, 0, 0, 0, 0, 1)

gSigmoRise@global:i = ftgen(1, 0, 8193, 19, 0.5, 1, 270, 1) // rising sigmoid
gSigmoFall@global:i = ftgen(11, 0, 8193, 19, 0.5, 1, 90, 1) // falling sigmoid

gLinRise@global:i = ftgen(2, 0, 8193, -7, 0, 8192, 1)
gLinFall@global:i = ftgen(12, 0, 8193, -7, 1, 8192, 0)

gexpRise@global:i = ftgen(3, 0, 8193, -5, 0.0001, 8192, 1)
gexpFall@global:i = ftgen(13, 0, 8193, -5, 1, 8192, 0.0001)

instr 1
  grainfreq:k = p5            // 4 grains per second
  distribution:k = 0          // periodic grain distribution
  disttab:i = -1              // (default) flat distribution used for grain distribution
  sync:a = a(0)               // no sync input
  env2amt:k = p7              // no secondary enveloping
  env2tab:i = gwidow          // default secondary envelope (flat)
  env_attack:i = gSigmoRise   // default attack envelope (flat)
  env_decay:i = gexpFall      // default decay envelope (flat)
  sustain_amount:k = p8       // time (in fraction of grain dur) at sustain level for each grain
  a_d_ratio:k = p9            // balance between attack and decay time
  duration:k = (0.5 + oscil(0.5, 0.1, -1)) * p11 + 70 // set grain duration relative to grain rate
  amp:k = 0.5                 // amp
  gainmasks:i = -1            // (default) no gain masking
  wavfreq:k = 240             // fundamental frequency of source waveform
  sweepshape:k = 0            // shape of frequency sweep (0=no sweep)
  wavfreqstarttab:i = -1      // default frequency sweep start (value in table = 1, which give no frequency modification)
  wavfreqendtab:i = -1        // default frequency sweep end (value in table = 1, which give no frequency modification)
  wavfm:a = a(0)              // no FM input
  fmamptab:i = -1             // default FM scaling (=1)
  fmenv:k = -1                // default FM envelope (flat)
  cosine:i = gCosine          // cosine ftable
  TrainCps:k = p4             // set trainlet cps equal to grain rate for single-cycle trainlet in each grain
  numpartials:k = 50          // number of partials in trainlet
  chroma:k = (0.5 + oscil(0.5, 4.21, -1)) * p12 + p6 // balance of partials in trainlet
  channelmasks:i = gchanMask  // (default) no channel masking, all grains to output 1
  randommask:k = p10          // no random grain masking
  waveform1:k = gSine         // source waveforms
  waveform2:k = gSine
  waveform3:k = gSine
  waveform4:k = gSine
  waveamptab:i = gmix         // (default) equal mix of all 4 sourcve waveforms and no amp for trainlets
  samplepos1:a = a(0)         // phase offset for reading source waveform
  samplepos2:a = a(0)
  samplepos3:a = a(0)
  samplepos4:a = a(0)
  wavekey1:k = 1              // original key for source waveform
  wavekey2:k = 1
  wavekey3:k = 1
  wavekey4:k = 1
  max_grains:i = 100          // max grains per k period

  a1:a, a2:a partikkel grainfreq, distribution, disttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, duration, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, samplepos1, samplepos2, samplepos3, samplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains

  outs a1, a2

endin
</CsInstruments>
<CsScore>
i 1 0  120 65   10    .0  0.7 .3 0.001 0    500 .3
i 1 0  120 280  10    .01 .7  0  0.001 .1   10  1
i 1 5  120 280  10    .01 .7  0  0.001 .1   100 .5
i 1 5  120 500  10.01 .01 .7  0  0.002 .2   100 .5
i 1 10 120 550  10.02 .01 .5  0  0.001 .3   100 .8
i 1 15 120 650  10    .01 0   .1 0.1   .91  .6
i 1 30 120 1000 10    .01 0.3 .0 0.6   .98  300 .6
i 1 35 120 1300 10    .01 0.3 .0 0.6   .995 200 .6
i 1 36 120 1100 10    .3  0.5 .0 0.2   .99  200 .6

i 1 50 120 1400 10 2 0.5 .3 0.3 .995 10000 .6
</CsScore>
</CsoundSynthesizer>
