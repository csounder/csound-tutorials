<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-partikkel-2-modern.csd: Partikkel, Second Example
// Joachim Heintz, Oeyvind Brandtsegg. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 20
nchnls = 2
0dbfs = 1

// Example by Joachim Heintz and Oeyvind Brandtsegg 2008

gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90) // cosine
gDisttab@global:i = ftgen(0, 0, 32768, 7, 0, 32768, 1) // for kdistribution
gFile@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 0) // soundfile for source waveform
gWin@global:i = ftgen(0, 0, 4096, 20, 9, 1) // grain envelope
gPan@global:i = ftgen(0, 0, 32768, -21, 1) // for panning (random values between 0 and 1)

// partikkel example, processing of soundfile
// uses the file "fox.wav"
instr 1

  // score parameters
  speed:i = p4                        // 1 = original speed
  grainrate:i = p5                    // grain rate
  grainsize:i = p6                    // grain size in ms
  icent:i = p7                        // transposition in cent
  posrand:i = p8                      // time position randomness (offset) of the pointer in ms
  icentrand:i = p9                    // transposition randomness in cents
  ipan:i = p10                        // panning narrow (0) to wide (1)
  dist:i = p11                        // grain distribution (0=periodic, 1=scattered)

  // get length of source wave file, needed for both transposition and time pointer
  filen:i = tableng:i(gFile)
  fildur:i = filen / sr

  // sync input (disabled)
  sync:a = a(0)

  // grain envelope
  env2amt:k = 1                       // use only secondary envelope
  env2tab:i = gWin                    // grain (secondary) envelope
  env_attack:i = -1                   // default attack envelope (flat)
  env_decay:i = -1                    // default decay envelope (flat)
  sustain_amount:k = 0.5              // no meaning in this case (use only secondary envelope, ienv2tab)
  a_d_ratio:k = 0.5                   // no meaning in this case (use only secondary envelope, ienv2tab)

  // amplitude
  amp:k = 0.4 * 0dbfs                 // grain amplitude
  gainmasks:i = -1                    // (default) no gain masking

  // transposition
  kcentrand:k = rand:k(icentrand)     // random transposition
  orig:i = 1 / fildur                 // original pitch
  wavfreq:k = orig * cent(icent + kcentrand)

  // other pitch related (disabled)
  sweepshape:k = 0                    // no frequency sweep
  wavfreqstarttab:i = -1              // default frequency sweep start
  wavfreqendtab:i = -1                // default frequency sweep end
  wavfm:a = a(0)                      // no FM input
  fmamptab:i = -1                     // default FM scaling (=1)
  fmenv:k = -1                        // default FM envelope (flat)

  // trainlet related (disabled)
  cosine:i = gCosine                  // cosine ftable
  TrainCps:k = grainrate              // set trainlet cps equal to grain rate for single-cycle trainlet in each grain
  numpartials:k = 1                   // number of partials in trainlet
  chroma:k = 1                        // balance of partials in trainlet

  // panning, using channel masks
  mid:i = 0.5                         // center
  leftmost:i = mid - ipan / 2
  rightmost:i = mid + ipan / 2
  gPanthis@global:i = ftgen(0, 0, 32768, -24, gPan, leftmost, rightmost) // rescales giPan according to ipan
  tablew 0, 0, gPanthis               // change index 0 ...
  tablew 32766, 1, gPanthis           // ... and 1 for ichannelmasks
  channelmasks:i = gPanthis           // ftable for panning

  // random gain masking (disabled)
  randommask:k = 0

  // source waveforms
  waveform1:k = gFile                 // source waveform
  waveform2:k = gFile                 // all 4 sources are the same
  waveform3:k = gFile
  waveform4:k = gFile
  waveamptab:i = -1                   // (default) equal mix of source waveforms and no amplitude for trainlets

  // time pointer
  filposphas:a = phasor:a(speed / fildur)
  // generate random deviation of the time pointer
  posrandsec:i = posrand / 1000       // ms -> sec
  posrand = posrandsec / fildur       // phase values (0-1)
  rndpos:k = linrand:k(posrand)       // random offset in phase values
  // add random deviation to the time pointer
  samplepos1:a = filposphas + rndpos  // resulting phase values (0-1)
  samplepos2:a = samplepos1
  samplepos3:a = samplepos1
  samplepos4:a = samplepos1

  // original key for each source waveform
  wavekey1:k = 1
  wavekey2:k = wavekey1
  wavekey3:k = wavekey1
  wavekey4:k = wavekey1

  // maximum number of grains per k-period
  max_grains:i = 100

  aL:a, aR:a partikkel grainrate, dist, gDisttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, grainsize, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform1, waveform2, waveform3, waveform4, waveamptab, samplepos1, samplepos2, samplepos3, samplepos4, wavekey1, wavekey2, wavekey3, wavekey4, max_grains

  outs aL, aR

endin
</CsInstruments>
<CsScore>
//i1 st dur   speed grate gsize cent posrnd cntrnd pan dist
i 1  0  2.757 1     200   15    0    0      0      0   0
s
i 1 0 2.757 1 200 15 400 0 0 0 0
s
i 1 0 2.757 1 15 450 400 0 0 0 0
s
i 1 0 2.757 1 15 450 400 0 0 0 0.4
s
i 1 0 2.757 1 200 15 0 400 0 0 1
s
i 1 0 5.514 .5 200 20 0 0 600 .5 1
s
i 1 0 11.028 .25 200 15 0 1000 400 1 1
</CsScore>
</CsoundSynthesizer>
