<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-live-grains-modern.csd: Granular Synthesis of Live Sound
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// live granular synthesis
// example for qutecsound
// written by joachim heintz
// jan 2010 / june 2011
// please send bug reports and suggestions
// to jh at joachimheintz.de

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1)  // Hamming
gWin2@global:i = ftgen(2, 0, 4096, 20, 2, 1)  // von Hann
gWin3@global:i = ftgen(3, 0, 4096, 20, 3, 1)  // Triangle (Bartlett)
gWin4@global:i = ftgen(4, 0, 4096, 20, 4, 1)  // Blackman (3-term)
gWin5@global:i = ftgen(5, 0, 4096, 20, 5, 1)  // Blackman-Harris (4-term)
gWin6@global:i = ftgen(6, 0, 4096, 20, 6, 1)  // Gauss
gWin7@global:i = ftgen(7, 0, 4096, 20, 7, 1, 6) // Kaiser
gWin8@global:i = ftgen(8, 0, 4096, 20, 8, 1)  // Rectangle
gWin9@global:i = ftgen(9, 0, 4096, 20, 9, 1)  // Sync
gLiveBuf@global:i = ftgen(0, 0, 16384, 2, 0)  // buffer for writing and reading live input
gDisttab@global:i = ftgen(0, 0, 32768, 7, 0, 32768, 1) // for kdistribution
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90) // cosine
gMaxGrLen@global:i = 0.1                      // maximaum grain length in seconds

opcode PartikkelSimpB(filtab:i, pnter:a, grainamp:k, grainrate:k, grainsize:k, dist:k, kcent:k, posrand:k, centrand:k, cosintab:i, disttab:i, win:i):a

  // amplitude
  amp:k = grainamp * 0dbfs
  // transposition
  centrand = rand:k(centrand)                 // random transposition
  orig:i = 1 / (ftlen(filtab) / sr)           // original pitch
  wavfreq:k = orig * cent(kcent + centrand)
  // pointer
  posrand = (posrand / 1000) * (sr / ftlen(filtab)) // random offset converted from ms to phase (0-1)
  rndpos:a = linrand:a(posrand)               // random offset in phase values
  samplepos:a = pnter + rndpos
  // other parameters
  max_grains:i = 1000                         // maximum number of grains per k-period
  sync:a = a(0)                               // no sync input
  wavfm:a = a(0)                              // no audio input for fm

  aout:a = partikkel(grainrate, dist, disttab, sync, 1, win, -1, -1, 0, 0, grainsize, amp, -1, wavfreq, 0, -1, -1, wavfm, -1, -1, cosintab, grainrate, 1, 1, -1, 0, filtab, filtab, filtab, filtab, -1, samplepos, samplepos, samplepos, samplepos, 1, 1, 1, 1, max_grains)
  xout aout
endop

opcode ShowLED_a(Soutchan:S, asig:a, ktrig:k, kdb:k, kdbrange:k):void
  // shows an audiosignal in an outvalue channel, in dB or raw amplitudes
  // Soutchan: string as name of the outvalue channel
  // asig: audio signal to be shown
  // kdispfreq: refresh frequency of the display (Hz)
  // kdb: 1 = show as db, 0 = show as raw amplitudes (both in the range 0-1)
  // kdbrange: if idb=1: which dB range is shown
  dispval:k = max_k(asig, ktrig, 1)
  if kdb != 0 then
  kdb = dbfsamp(dispval)
  val:k = (kdbrange + kdb) / kdbrange
  else
  val = dispval
  endif
  if ktrig == 1 then

  endif
endop

opcode ShowOver_a(Soutchan:S, asig:a, ktrig:k, hold:k):void
  // shows if asig has been larger than 1 and stays khold seconds
  // Soutchan: string as name of the outvalue channel
  // kdispfreq: refresh frequency of the display (Hz)
  kon:k init 0
  tim:k = times:k()
  kstart:k init 0
  end:k init 0
  hold = (hold < 0.01 ? 0.01 : hold)          // avoiding too short hold times
  kmax:k = max_k(asig, ktrig, 1)
  if kon == 0 && kmax > 1 && ktrig == 1 then
  kstart = tim
  end = kstart + hold

  kon = 1
  endif
  if kon == 1 && tim > end && ktrig == 1 then

  kon = 0
  endif
endop

instr 1                                       // master instrument
  // ;get live input and write to buffer (ftable) giLiveBuf
  LiveInPre:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  ingaindb:k init -7.47692                    // Input gain, -40 to 12
  LiveInGain:k = ampdb(ingaindb)
  LiveInPost:a = LiveInPre * LiveInGain
  iphasfreq:i = 1 / (ftlen(gLiveBuf) / sr)    // phasor frequency
  freeze:k init 0                             // Granular: On
  kphasfreq:k = (freeze == 1 ? 0 : iphasfreq)
  writpnt:a = phasor:a(kphasfreq)
  tablew LiveInPost, writpnt, gLiveBuf, 1, 0, 1

  // ;create an instrument for a readpointer which is giMaxGrLen seconds later than the writepointer
  event_i "i", 2, gMaxGrLen, -1, iphasfreq

  // ;show live input
  gTrigDisp@global:k = metro(10)
  gshowdb@global:k init 1                     // Range, 0 to 1: raw amps | dB
  gdbrange@global:k init 50                   // dbrange, 1 to 1e+12
  ShowLED_a "LiveInPre", LiveInPre, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPreOver", LiveInPre, gTrigDisp, 2
  ShowLED_a "LiveInPost", LiveInPost, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "LiveInPostOver", LiveInPost, gTrigDisp, 2

  // ;select shape of the grain envelope and show it
  winshape:k init 8                           // Granular: Select window function, 0 to 8: Hamming | von Hann | Triangle | Blackman | Blackman-Harris | Gauss | Kaiser | Rectangle | Sync
  // 5=Gauss, 6=Kaiser, 7=Rectangle, 8=Sync
  event_i "i", 10, 0, -1, i(winshape) + 1

  // ;triggers i 10 at the beginning and whenever the grain envelope has changed
  kchanged:k = changed(winshape)              // sends 1 if the windowshape has changed
  if kchanged == 1 then
  event "i", -10, 0, -1                       // turn off previous instance of i10
  event "i", 10, 0, -1, winshape + 1          // turn on new instance
  endif
endin

instr 2                                       // creates the pointer for reading the buffer giLiveBuf
  iphasfreq:i = p4                            // usual phasor frequency (calculated and sent by instr 1)
  freeze:k init 0                             // Granular: On
  kphasfreq:k = (freeze == 1 ? 0 : iphasfreq) // otherwise use kphasfreq
  readpnt:a = phasor:a(kphasfreq)
  chnset readpnt, "readpnt"                   // sends areadpnt to the channel 'readpnt'
endin

instr 10                                      // performs granular synthesis
  // ;parameters for the partikkel opcode
  win:i = p4                                  // shape of the grain window
  filtab:i = gLiveBuf                         // buffer to read
  pnt:a init 0                                // initializing the read pointer
  grainrate:k init 151.829                    // Granular: Grain rate, 1 to 1000
  grainsize:k init 100                        // Granular: Grain size, 1 to 1000
  kcent:k init 0                              // Granular: Transposition, -10000 to 10000
  graindb:k init -2.55484                     // Output gain, -40 to 12
  grainamp:k = ampdb(graindb)
  dist:k init 1                               // Granular: Periodic, 0 to 1
  posrand:k init 1.88679                      // Granular: Position random, 0 to 1000
  centrand:k init 0                           // Granular: Cents random, 0 to 1000
  cosintab:i = gCosine                        // ftable with a cosine waveform
  disttab:i = gDisttab                        // ftable with values for scattered distribution
  pnt = chnget:a("readpnt")                   // pointer generated

  // ;granular synthesis
  agrain:a = PartikkelSimpB(filtab, pnt, grainamp, grainrate, grainsize, dist, kcent, posrand, centrand, cosintab, disttab, win)
  outall agrain * 0.37

  // ;show output
  ShowLED_a "out", agrain, gTrigDisp, gshowdb, gdbrange
  ShowOver_a "outover", agrain, gTrigDisp, 2
endin
</CsInstruments>
<CsScore>
i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
