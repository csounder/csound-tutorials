<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-granular-looper-modern.csd: A Looper Made of Grains
// Tobias Bercu. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 20, 2, 1)
Tab3@global:i = ftgen(3, 0, 1024, 16, 0, 512, 0, 1, 512, 0, 0)

ggate@global:k init 1
gamix@global:a init 0
gkmix@global:k init 0
gkon@global:k init 0
gphsr@global:k init 0
gsec@global:k init 0
gtablen@global:k init 0
gaudio@global:i = ftgen(10, 0, 2^18, -7, 0, 2^18, 0)   // audio data storage
gaudio2@global:i = ftgen(11, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio3@global:i = ftgen(12, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio4@global:i = ftgen(13, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio5@global:i = ftgen(14, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio6@global:i = ftgen(15, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio7@global:i = ftgen(16, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio8@global:i = ftgen(17, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio9@global:i = ftgen(18, 0, 2^18, -7, 0, 2^18, 0)  // audio data storage
gaudio10@global:i = ftgen(19, 0, 2^18, -7, 0, 2^18, 0) // audio data storage

ga2@global:a init 0
gbunk@global:i = ftgen(0, 0, 2^18, -7, 0, 2^18, 0)     // blank table used to zero tables
gpoly@global:k init 2
gndx@global:k init 0
prealloc 20, 20
// gkonce init 0
instr 1                                                // audio input / gui

  ga1@global:a = diskin2:a("fox.wav", 1, 0, 1)         // the live input
  gmode@global:k init 1                                // Mode, 0 to 1: syncgrain | soundwarp
  gkon init 0                                          // B on
  gthreshold@global:k init 0.0171698                   // Threshold, 0 to 0.5
  // printk 0.1, gkon
  gLoopEnd@global:k init 0.00000000                    // Loop end, 0 to 1
  gphsr init 0                                         // Pointer path, 0 to 2: forward | for-back | backward
  gnotelen@global:k init 3.65854                       // Note length, 0.1 to 10
  gmodulo@global:i = 10
  tablen:i = tableng:i(gaudio)                         // samples
  gtablen = tablen * (gLoopEnd)
  gsec = gtablen / sr                                  // length in seconds

  // printk 0.1, gkon
  trig2:k = trigger(gkon, 0.5, 1)
  // schedkwhen ktrig2,0,1,-18,0,0.1
  // schedkwhen ktrig2,0,1,-19,0,0.1
  schedkwhen trig2, 0, 0, -20, 0, 0.1
endin

instr 3                                                // trigger ; triggers sampling/granular playback

  kRms:k = rms(ga1)
  Thresh:k = gthreshold
  Wait:i = 10000                                       // prevent repeats wait time (in samples)
  Timer:k init Wait + 1                                // initial timer value
  SampTim:i = 0.1                                      // time across which change in RMS will be measured
  RmsPrev:k = delayk(kRms, SampTim)                    // delayed RMS (previous)
  Change:k = kRms - RmsPrev                            // change
  if (Timer > Wait) then                               // if we are beyond the wait time...
  gTrig@global:k = Change > Thresh ? 1 : 0             // trigger if threshold exceeded
  Timer = gTrig == 1 ? 0 : Timer                       // reset timer when a trigger generated
  else                                                 // otherwise (we are within the wait time buffer)
  Timer += ksmps                                       // increment timer
  gTrig = 0                                            // Cancel trigger
  endif
  if gTrig=1 then
  gpoly += 1
  endif
  gpoly = gpoly % gmodulo
  if gkon=1 then
  if gmode=0 then
  // schedkwhen gkTrig, 0, 1, -19,0,0;syncgrain
  // schedkwhen gkTrig, 0, 1, 20,0,0;syncgrain
  schedkwhen gTrig, 0, 0, 19, 0, -1, gpoly             // syncgrain
  schedkwhen gTrig, 0, 0, 20, 0, 0.01, gpoly           // syncgrain
  elseif gmode=1 then
  // schedkwhen gkTrig, 0, 1, -18,0,0;sndwrp
  schedkwhen gTrig, 0, 0, 17, 0, -1, gpoly             // pointer writer (this will turn itself off)
  schedkwhen gTrig, 0, 0, 18, 0.01, gnotelen, gpoly
  endif
  endif
endin

instr 17                                               // write audio to table

  tablecopy ((p4 + 1) % gmodulo) + 10, gbunk           // clear next table to be filled
  voc:i = p4 + 10                                      // will choose next ftable to recieve audio
  tablen:i = tableng:i(gaudio)
  sec:i = tablen / sr                                  // length in seconds
  aphas:a = phasor:a(1 / sec)

  aphas = aphas * tablen                               // rescale write pointer for table in samples
  env:a = linsegr:a(0, 0.1, 0.3, 0.1, 1, 0.005, 0)
  tablew ga1 * env, aphas, voc

  kphas:k = downsamp(aphas)
  trig:k = trigger(kphas, i(gLoopEnd) * tablen, 0)
  if trig=1 then
  turnoff
  endif
endin

instr 18                                               // sndwarp playback
  voc:i = p4 + 10
  tablen:i = tableng:i(gaudio)
  sec:i = ((tablen * i(gLoopEnd))) / sr
  phas:a = phasor:a(1 / sec)
  phas = phas * (sec) / 2
  resample:k = 2                                       // *ioct2 ;pitch
  beg:i = 0
  wsize:i = 12000
  randw:i = 4000
  overlap:i = 32
  timemode:i = 1

  env:a = linsegr:a(0, 0.1, 0.3, 0.1, 1, i(gnotelen), 0)

  aL:a sndwarp 0.3 * env, phas, resample, voc, beg, wsize, randw, overlap, 2, timemode
  ga2 += aL
  ga1 = ga2
endin

instr 19                                               // syncgrain
  tablecopy ((p4 + 1) % gmodulo) + 10, gbunk           // clear next table to be filled
  voc:i = p4 + 10                                      // will choose ftable 10,11,or 12
  tablen:i = tableng:i(gaudio)
  sec:i = tablen / sr                                  // length in seconds
  aphas:a = phasor:a(1 / sec)

  aphas = aphas * tablen                               // rescale write pointer for table in samples
  env:a = linsegr:a(0, 0.03, 1, 0.005, 0)
  tablew ga1 * env, aphas, voc

  kphas:k = downsamp(aphas)
  trig:k = trigger(kphas, i(gLoopEnd) * tablen, 0)
  if trig=1 then
  turnoff
  endif
endin

instr 20
  voc:i = p4 + 10

  olaps:i = 16
  grsize:k = 1
  dens:k = (olaps / grsize)
  kstr:k = 0.01
  kpitch:k = 2                                         // pitchscale

  env:a = linsegr:a(0, 0.1, 1, i(gnotelen), 0)

  sig:a = syncgrain(1, dens, kpitch, grsize, kstr, voc, 2, olaps)
  ga2 += sig * env
  ga1 = ga2
endin

instr 99                                               // out
  kgate:k = 1 - gTrig
  agate:a = upsamp(kgate)
  agate = tone(agate, 1000)
  kg:k = downsamp(agate)
  // printk 0.1,kg
  outs ga1 * 0.85, ga1 * 0.85                          // *agate, ga1*agate
  ga1 = 0
  ga2 = 0
endin

instr 100                                              // init
  // outvalue "b_on", 0
  // outvalue "speed", 1
endin
</CsInstruments>
<CsScore>
i 1   0 36
i 3   0 36
i 99  0 36
i 100 0 0.1
</CsScore>
</CsoundSynthesizer>
