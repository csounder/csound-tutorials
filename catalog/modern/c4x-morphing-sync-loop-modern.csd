<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-morphing-sync-loop-modern.csd: Loop with a Changing Grain
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gtabsize@global:i = 2^20
gbufL@global:i = ftgen(1, 0, 0, 1, "fox.wav", 0, 0, 1)
gbufR@global:i = ftgen(2, 0, 0, 1, "fox.wav", 0, 0, 1)

gMfTabSize@global:i = 8192
gmorf@global:i = ftgen(9, 0, 9, -2, 11, 12, 13, 14, 15, 16, 17, 18, 19)
gmres@global:i = ftgen(10, 0, gMfTabSize, 10, 1)
gwf1@global:i = ftgen(11, 0, gMfTabSize, 20, 1, 1)
gwf2@global:i = ftgen(12, 0, gMfTabSize, 20, 2, 1)
gwf3@global:i = ftgen(13, 0, gMfTabSize, 20, 3, 1)
gwf4@global:i = ftgen(14, 0, gMfTabSize, 20, 4, 1)
gwf5@global:i = ftgen(15, 0, gMfTabSize, 20, 5, 1)
gwf6@global:i = ftgen(16, 0, gMfTabSize, 20, 6, 1, 1)
gwf7@global:i = ftgen(17, 0, gMfTabSize, 20, 7, 1, 8)
gwf8@global:i = ftgen(18, 0, gMfTabSize, 20, 8, 1)
gwf9@global:i = ftgen(19, 0, gMfTabSize, 20, 9, 1)

gbpm@global:i = 120
gbtfrq@global:i = (gbpm / 60)

instr 2
  wfmindex:k init 4        // Shape of the grains, 0 to 8
  ftmorf wfmindex, 9, 10
endin

instr 1
  ampgain:k init 0.7       // Level, 0 to 1
  // kampenv madsr .01, 0, 1, .02
  amp:k = ampgain          // * kampenv

  olaps:i = 2
  olaps = 2
  grsize:k init 0.1
  grsize = 0.12            // Size of a grain, 0.02 to 0.5
  grsize = port(grsize, 0.15, -1) // prevent exploding
  freq:k = olaps / grsize  // frequency of grain generation, or density, in grains/sec.

  ips:i = 1 / olaps

  kts:k = 0.5              // Speed, 0.05 to 2
  kts = portk(kts, 0.01, 1)
  kpitch:k = 1             // Pitch, 0.25 to 4
  portTime:k init 0.1
  kpitch = portk(kpitch, portTime, -1)

  prate:k = ips * kts

  lstart:k init 0
  lend:k init 2.6

  istart:i = 0
  // istart = i(klend)

  sigL:a = syncloop(amp, freq, kpitch, grsize, prate, lstart, lend, 1, 10, olaps, istart)
  sigR:a = syncloop(amp, freq, kpitch, grsize, prate, lstart, lend, 2, 10, olaps, istart)

  sigL = clip(sigL, 1, 1)
  sigR = clip(sigR, 1, 1)

  outs sigL, sigR

endin
</CsInstruments>
<CsScore>
i 2 0 14
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
