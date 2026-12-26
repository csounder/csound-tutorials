<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-streaminggranular-modern.csd: Streaming Granular
// Joachim Heintz, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  StreamingGranular
// ; Adapted from the QuteCsound Example:
// ;  "Live Granular" by Joachim Heintz
// ;  joachimheintz.de
// ; Adapted for CsoundForLive by Colman O'Reilly
// ;  www.csoundforlive.com

ggrainrate@global:k init 66                   // Grain: Rate, 1 to 200
gcent@global:k init 0                         // Pitch: Shift, -1200 to 1200
ggrainamp@global:k init 1                     // Output gain, 0.001 to 4
gdist@global:k init 0.5                       // Grain: Distribution, 0 to 1
gposrand@global:k init 984                    // Position random, 0 to 5000
gcentrand@global:k init 31                    // Pitch: Random, 0 to 999
seed 0

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1)  // Hamming
gWin2@global:i = ftgen(2, 0, 4096, 20, 2, 1)  // von Hann
gWin3@global:i = ftgen(3, 0, 4096, 20, 3, 1)  // Triangle (Bartlett)
gWin4@global:i = ftgen(4, 0, 4096, 20, 4, 1)  // Blackman (3-term)
gWin5@global:i = ftgen(5, 0, 4096, 20, 5, 1)  // Blackman-Harris (4-term)
gWin6@global:i = ftgen(6, 0, 4096, 20, 6, 1)  // Gauss
gWin7@global:i = ftgen(7, 0, 4096, 20, 7, 1, 6) // Kaiser
gWin8@global:i = ftgen(8, 0, 4096, 20, 8, 1)  // Rectangle
gWin9@global:i = ftgen(9, 0, 4096, 20, 9, 1)  // Sync
gLiveBuf@global:i = ftgen(0, 0, 16384, 2, 0)
gDisttab@global:i = ftgen(0, 0, 32768, 7, 0, 32768, 1)
gCosine@global:i = ftgen(0, 0, 8193, 9, 1, 1, 90)
gMaxGrLen@global:i = 0.1

opcode PartikkelSimpB(filtab:i, pnter:a, grainamp:k, grainrate:k, grainsize:k, dist:k, kcent:k, posrand:k, centrand:k, cosintab:i, disttab:i, win:i):a
  amp:k = grainamp * 0dbfs
  centrand = rand:k(centrand)
  orig:i = 1 / (ftlen(filtab) / sr)
  wavfreq:k = orig * cent(kcent + centrand)
  posrand = (posrand / 1000) * (sr / ftlen(filtab))
  rndpos:a = linrand:a(posrand)
  samplepos:a = pnter + rndpos
  max_grains:i = 1000
  sync:a = a(0)
  wavfm:a = a(0)
  aout:a = partikkel(grainrate, dist, disttab, sync, 1, win, -1, -1, 0, 0, grainsize, amp, -1, wavfreq, 0, -1, -1, wavfm, -1, -1, cosintab, grainrate, 1, 1, -1, 0, filtab, filtab, filtab, filtab, -1, samplepos, samplepos, samplepos, samplepos, 1, 1, 1, 1, max_grains)
  xout aout
endop

instr 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  aR:a = aL
  LiveInPre:a = (aL + aR) * 0.5

  LiveInGain:k init 0.9                       // Input gain, 0.001 to 4
  LiveInPost:a = LiveInPre * LiveInGain
  iphasfreq:i = 1 / (ftlen(gLiveBuf) / sr)
  freeze:k init 0                             // Freeze, 0 to 1
  kphasfreq:k = (freeze == 1 ? 0 : iphasfreq)
  writpnt:a = phasor:a(kphasfreq)
  tablew LiveInPost, writpnt, gLiveBuf, 1, 0, 1
  event_i "i", 2, gMaxGrLen, -1, iphasfreq
  gTrigDisp@global:k = metro(10)
  gdbrange@global:k = 50

  grainsize:k init 59                         // Grain: Size, 0.001 to 100
  grainfine:k init 1                          // Grain: Fine, 0.01 to 1
  ggrainsize@global:k = grainsize * grainfine

  winshape:k init 0                           // Grain: Window, 0 to 8
  event_i "i", 10, 0, -1, i(winshape) + 1
  kchanged:k = changed(winshape)
  if kchanged == 1 then
  event "i", -10, 0, -1
  event "i", 10, 0, -1, winshape + 1
  endif
endin

instr 2
  iphasfreq:i = p4
  freeze:k init 0                             // Freeze, 0 to 1
  kphasfreq:k = (freeze == 1 ? 0 : iphasfreq)
  readpnt:a = phasor:a(kphasfreq)
  chnset readpnt, "readpnt"
endin

instr 10
  gainfix:i = 0.5

  win:i = p4
  filtab:i = gLiveBuf
  pnt:a init 0
  cosintab:i = gCosine
  disttab:i = gDisttab
  pnt = chnget:a("readpnt")

  agrain:a = PartikkelSimpB(filtab, pnt, ggrainamp, ggrainrate, ggrainsize, gdist, gcent, gposrand, gcentrand, cosintab, disttab, win)

  outs (agrain * gainfix) * 0.61, (agrain * gainfix) * 0.61

endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
