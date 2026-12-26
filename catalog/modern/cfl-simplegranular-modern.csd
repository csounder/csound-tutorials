<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-simplegranular-modern.csd: Simple Granular
// Joachim Heintz, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; Simple Granular
// ; Adapted from the QuteCsound Example:
// ;  "SF Granular"
// ;  by Joachim Heintz
// ; And influenced by the examples of Ãyvind Brandtsegg
// ;    Adapted for CsoundForLive by Colman O'Reilly
// ;    www.csoundforlive.com
ggrs1@global:k init 100                // Grain size, 1 to 100
ggrr1@global:k init 200                // Grain rate, 0 to 200
gspeed1@global:k init 1                // Speed 1, -5 to 5

turnon 1
gsamplepos@global:k init 0

gWin1@global:i = ftgen(762, 0, 4096, 20, 1, 1)
gDisttab@global:i = ftgen(0, 0, 32768, 7, 0, 32768, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gPan@global:i = ftgen(0, 0, 32768, -21, 1)
gWin1 = ftgen(1, 0, 4096, 20, 1, 1)
gWin2@global:i = ftgen(2, 0, 4096, 20, 2, 1)
gWin3@global:i = ftgen(3, 0, 4096, 20, 3, 1)
gWin4@global:i = ftgen(4, 0, 4096, 20, 4, 1)
gWin5@global:i = ftgen(5, 0, 4096, 20, 5, 1)
gWin6@global:i = ftgen(6, 0, 4096, 20, 6, 1)
gWin7@global:i = ftgen(7, 0, 4096, 20, 7, 1, 6)
gWin8@global:i = ftgen(8, 0, 4096, 20, 8, 1)
gWin9@global:i = ftgen(9, 0, 4096, 20, 9, 1)
instr 1999                             // the end
  event_i "e", 0, 33
endin

instr 1

  trig:k = metro(100)
  if (trig == 1) then

  change:k init 0                      // Change

  endif

  kSwitch:k = changed(change)
  if kSwitch == 1 then

  turnoff2 2, 0, 0
  endif

  gWin1 = ftgen(762, 0, 4096, 20, 1, 1)
  gDisttab = ftgen(0, 0, 32768, 7, 0, 32768, 1)
  gCosine = ftgen(0, 0, 8193, 9, 1, 1, 90)
  gPan = ftgen(0, 0, 32768, -21, 1)

  gWin1 = ftgen(1, 0, 4096, 20, 1, 1)  // Hamming
  gWin2 = ftgen(2, 0, 4096, 20, 2, 1)  // von Hann
  gWin3 = ftgen(3, 0, 4096, 20, 3, 1)  // Triangle (Bartlett)
  gWin4 = ftgen(4, 0, 4096, 20, 4, 1)  // Blackman (3-term)
  gWin5 = ftgen(5, 0, 4096, 20, 5, 1)  // Blackman-Harris (4-term)
  gWin6 = ftgen(6, 0, 4096, 20, 6, 1)  // Gauss
  gWin7 = ftgen(7, 0, 4096, 20, 7, 1, 6) // Kaiser
  gWin8 = ftgen(8, 0, 4096, 20, 8, 1)  // Rectangle
  gWin9 = ftgen(9, 0, 4096, 20, 9, 1)  // Sync

endin

// ; SoundFile Granular Synthesizer
instr 2
  gSfilename@global:S = "fox.wav"
  gFilep1@global:i = ftgen(401, 0, 0, -1, gSfilename, 0, 0, 1)

  speed1:k = gspeed1
  kgrr1:k = ggrr1
  grs1:k = ggrs1

  win:i = 762
  gksamplepos:i = 0
  filtab:i = gWin1
  speed:k = speed1
  grainrate:k = kgrr1
  grainsize:k = grs1
  kcent:k = 1
  grainamp:k = 1
  dist:k = 0.5
  posrand:k = 0
  centrand:k = 0
  kpan:k = 1
  cosintab:i = gCosine
  disttab:i = gDisttab
  File:i = gFilep1
  waveform:k = File
  max_grains:i = 200

  // ; Unused Constants:
  sync:a = a(0)
  env2amt:k = 1
  env2tab:i = win
  env_attack:i = -1
  env_decay:i = -1
  sustain_amount:k = 0.5
  a_d_ratio:k = 0.5
  gainmasks:i = -1
  sweepshape:k = 0
  wavfreqstarttab:i = -1
  wavfreqendtab:i = -1
  wavfm:a = a(0)
  fmamptab:i = -1
  fmenv:k = -1
  cosine:i = gCosine
  TrainCps:k = grainrate
  numpartials:k = 1
  chroma:k = 1
  randommask:k = 0
  waveamptab:i = -1
  wavekey:k = 1
  amp:k = 0.3
  centrand = rand:k(centrand)
  channelmasks:i = gPan
  rndpos:a = a(0)
  tablew 0, 0, gPan
  tablew 32766, 1, gPan

  filen:i = tableng:i(File)
  fildur:i = filelen(gSfilename)
  orig:i = 1 / fildur
  wavfreq:k = orig * cent(centrand)
  filposphas:a = phasor:a(speed / fildur, gksamplepos)
  samplepos:a = filposphas

  grL1:a, agrR1:a partikkel grainrate, dist, gDisttab, sync, env2amt, env2tab, env_attack, env_decay, sustain_amount, a_d_ratio, grainsize, amp, gainmasks, wavfreq, sweepshape, wavfreqstarttab, wavfreqendtab, wavfm, fmamptab, fmenv, cosine, TrainCps, numpartials, chroma, channelmasks, randommask, waveform, waveform, waveform, waveform, waveamptab, samplepos, samplepos, samplepos, samplepos, wavekey, wavekey, wavekey, wavekey, max_grains
  outs grL1 * 0.44, agrR1 * 0.44
endin

instr 3
  turnoff2 2, 0, 0
  gSfilename = "fox.wav"
endin
</CsInstruments>
<CsScore>
i 1999 0 33  // stops after 33 seconds
i 2    0 30
</CsScore>
</CsoundSynthesizer>
