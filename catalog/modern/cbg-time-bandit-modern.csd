<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-time-bandit-modern.csd: Time Bandit
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

giSpeedGraph ftgen     101, 0, 16384, -7, 0.5, 16384, 0.5
giSpeedScale ftgen     201, 0, 4096, -16, 0.5, 2048, 0, 1, 2048, 0, 2
giFiltScale ftgen     202, 0, 4096, -16, 0, 2048, 0, 0.5, 2048, 0, 1

giFFTSizes[] array     16384, 8192, 4096, 2048, 1024, 512, 256, 128, 64 // an array is used to store FFT window sizes

gSfilepath =         "808loop.wav"

          opcode    FileNameFromPath, S, S // Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                             // Read in the file path string
icnt      strlen    Ssrc                  // Get the length of the file path string
LOOP:                                     // Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt            // Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE        // If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP      // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                   // Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1      // Create a new string of just the file name
          xout      Sname                 // Send it back to the caller instrument
          endop

          instr     1
gkPlayStop init      1                    // Controls: Play
gSfilepath =         "808loop.wav"
gkUniLine init      0.5                   // Uni line, 0 to 1
kMinSpd   init      0.5                   // Range: Minimum, 0.01 to 16
kMaxSpd   init      2                     // Range: Maximum, 0.01 to 16
gkRange   init      0.1                   // Random LFO: Range, 0 to 0.5
gkRate    init      10                    // Random LFO: Rate, 1 to 250
gkLock    init      0                     // Quality: Lock
gkRecOut  init      0                     // Controls: REC out
gkBaseFilt init      4                    // Filter: Minimum, 4 to 14
gkMaxFilt init      14                    // Filter: Maximum, 4 to 14
gkShapeFilt init      1                   // Filter: Shape, 0.25 to 2
gkNPoles  init      2                     // Filter: Number of poles, 2 to 80
gkListenAhead init      0.01              // Follow: Listen ahead, -0.5 to 0.5
gkAttack  init      0.01                  // Follow: Attack, 0 to 100
gkRelease init      50                    // Follow: Release, 0 to 100
gkFollowShape init      1                 // Follow: Shape, 0.25 to 8
gkFollowSens init      0.25               // Follow: Sensitivity, 0 to 1

gkListenAheadTrig init      0.01          // Trigger: Listen ahead, -0.5 to 0.5
gkTimeTrig init      0.01                 // Trigger: Time, 0.001 to 0.2
gkThreshTrig init      0.04               // Trigger: Threshold, 0.01 to 0.1
gkWaitTrig init      1000                 // Trigger: Wait, 10 to 10000
gkSensTrig init      0.9                  // Trigger: Random amplitude, 0 to 1

          if changed:k(gkUniLine,kMinSpd,kMaxSpd)==1 then
          reinit    UPDATE_UNILINE
          endif
UPDATE_UNILINE:

giSpeedScale ftgen     201, 0, 4096, -16, i(kMinSpd), limit:i(4096*i(gkUniLine), 1, 4096), 0, 1, \
                      limit:i(4096*(1-i(gkUniLine)), 0, 4096), 0, i(kMaxSpd)
giFiltScale ftgen     202, 0, 4096, -16, 0, limit:i(4096*i(gkUniLine), 1, 4096), 0, 0.5, limit:i(4096*(1-i(gkUniLine)), 0, 4096), 0, 1
          rireturn
          if changed:k(gSfilepath)==1 then // call instrument to update waveform viewer
          event     "i", 99, 0, 0
          endif

gkMode    init      1                     // Mode, 1 to 5: Varispeed | Timestretch | Pitch Shift | Filter | Vari/Filter
ktrig     trigger   gkPlayStop, 0.5, 0    // if play/stop button toggles from low (0) to high (1) generate a '1' trigger
          schedkwhen ktrig, 0, 0, 1 + gkMode, 0, -1 // start instrument 2

kRandomise init      0                    // Random LFO: Random
          if trigger:k(kRandomise,0.5,0)==1 then
          event     "i", 10, 0, 0.1
          endif

kLFO      init      0                     // Random LFO: LFO
          if trigger:k(kLFO,0.5,0)==1 then
          event     "i", 11, 0, 0.1
          endif

kFollow   init      0                     // Follow: On
          if trigger:k(kFollow,0.5,0)==1 then
          event     "i", 12, 0, -1
          chnset    k(0), "Follow"
          endif

kTrigger  init      1                     // Trigger: On
          if trigger:k(kTrigger,0.5,0)==1 then
          event     "i", 13, 0, -1
          chnset    k(0), "Trigger"
          endif

          if trigger:k(gkRecOut,0.5,0)==1 then
          chnset    k(1), "PlayStop"
          event     "i", 1000, 0, -1
          endif

          endin

          instr     99                    // load sound file
gichans   filenchnls gSfilepath           // derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
giFileSamps =         nsamp(gitableL)     // derive the file duration in samples
giFileLen filelen   gSfilepath            // derive the file duration in seconds
gkTabLen  init      ftlen(gitableL)       // table length in sample frames
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                     // if no string has yet been loaded giReady will be zero

// WRITE FILE NAME TO GUI
Sname     FileNameFromPath gSfilepath     // Call UDO to extract file name from the full path

          endin

// varispeed
          instr     2

          if gkPlayStop==0 then           // if play/stop is off (stop)...
          turnoff                         // turn off this instrument
          endif

          if strlen:i(gSfilepath)==0 then
          turnoff2  p1, 0, 0
          endif

iLen      filelen   gSfilepath
kNdx      init      0
kSpdGrph  tablei    kNdx, giSpeedGraph
kSpd      tablei    kSpdGrph, giSpeedScale, 1

          if gichans==1 then
aL        diskin2   gSfilepath, kSpd, 0, 0, 0, 128
aR        =         aL
          else
aL, aR    diskin2   gSfilepath, kSpd, 0, 0, 0, 128
          endif
          outs      aL*.85, aR*.85

kNdx      +=        (ftlen(giSpeedGraph)  /   (iLen * kr)) * kSpd

// scrubber

          if kNdx>ftlen(giSpeedGraph) then
          chnset    k(0), "PlayStop"
          turnoff
          endif

          endin

// timestretch
          instr     3

          if gkPlayStop==0 then           // if play/stop is off (stop)...
          turnoff                         // turn off this instrument
          endif

          if strlen:i(gSfilepath)==0 then
          turnoff2  p1, 0, 0
          endif

ifftsize  =         4                     // Quality: FFT size, 1 to 9: 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64
ifftsize  =         giFFTSizes[ifftsize-1]

iLen      =         ftlen(gitableL)/sr
kNdx      init      0
kSpdGrph  table     kNdx, giSpeedGraph
kSpd      table     kSpdGrph, giSpeedScale, 1

kamp      =         1
kpitch    =         1
idecim    =         8

kPnt      init      0
          if trigger:k(kPnt,iLen,0)==1 then
          chnset    k(0), "PlayStop"
          endif

kPnt      limit     kPnt, 0, iLen
          if gichans==1 then
aL        mincer    a(kPnt), kamp, kpitch, gitableL, gkLock, ifftsize, idecim
aR        =         aL
          else
aL        mincer    a(kPnt), kamp, kpitch, gitableL, gkLock, ifftsize, idecim
aR        mincer    a(kPnt), kamp, kpitch, gitableR, gkLock, ifftsize, idecim
          endif
          outs      aL*.85, aR*.85

// scrubber

          if kPnt-5*ksmps/kr>iLen then
          chnset    k(0), "PlayStop"
          endif

kPnt      +=        (1/kr) * kSpd

kNdx      +=        (ftlen(101)  /   (iLen * kr)) * kSpd

          endin

// pitch shift
          instr     4

          if gkPlayStop==0 then           // if play/stop is off (stop)...
          turnoff                         // turn off this instrument
          endif

          if strlen:i(gSfilepath)==0 then
          turnoff2  p1, 0, 0
          endif

ifftsize  =         4                     // Quality: FFT size, 1 to 9: 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64
ifftsize  =         giFFTSizes[ifftsize-1]

iLen      =         ftlen(gitableL)/sr
kNdx      init      0
kSpdGrph  table     kNdx, giSpeedGraph
kSpd      table     kSpdGrph, giSpeedScale, 1

kamp      =         1
kpitch    =         1
idecim    =         8

aPnt      line      0, iLen, iLen

          if trigger:k(k(aPnt),iLen,0)==1 then
          chnset    k(0), "PlayStop"
          endif

aPnt      limit     aPnt, 0, iLen

          if gichans==1 then
aL        mincer    aPnt, kamp, kSpd, gitableL, gkLock, ifftsize, idecim
aR        =         aL
          else
aL        mincer    aPnt, kamp, kSpd, gitableL, gkLock, ifftsize, idecim
aR        mincer    aPnt, kamp, kSpd, gitableR, gkLock, ifftsize, idecim
          endif
          outs      aL*.85, aR*.85

// scrubber

          if k(aPnt)-5*ksmps/kr>iLen then
          chnset    k(0), "PlayStop"
          endif

kNdx      +=        (ftlen(101)  /   (iLen * kr))

          endin

// filter
          instr     5

          if gkPlayStop==0 then           // if play/stop is off (stop)...
          turnoff                         // turn off this instrument
          endif

          if strlen:i(gSfilepath)==0 then
          turnoff2  p1, 0, 0
          endif

iLen      filelen   gSfilepath
kNdx      init      0
kSpdGrph  tablei    kNdx, giSpeedGraph

kPortTime linseg    0, 0.001, 0.005

kFilt     table     kSpdGrph, giFiltScale, 1
kLPF      limit     kFilt * 2, 0, 1
kLPF      scale     (kLPF^gkShapeFilt), 14, gkBaseFilt
kLPF      limit     cpsoct(kLPF), 20, 20000
kLPF      portk     kLPF, kPortTime

kHPF      limit     (kFilt*2) - 1, 0, 1
kHPF      scale     (kHPF^(1/gkShapeFilt)), gkMaxFilt, 4
kHPF      limit     cpsoct(kHPF), 20, 20000
kHPF      portk     kHPF, kPortTime

          if gichans==1 then
aL        diskin2   gSfilepath, 1, 0, 0, 0, 4
aR        =         aL
          else
aL, aR    diskin2   gSfilepath, 1, 0, 0, 0, 4
          endif

          if changed(gkNPoles)==1 then
          reinit    REINIT_FILTER1
          endif
REINIT_FILTER1:
aL        clfilt    aL, kLPF, 0, i(gkNPoles)
aR        clfilt    aR, kLPF, 0, i(gkNPoles)

aL        clfilt    aL, kHPF, 1, i(gkNPoles)
aR        clfilt    aR, kHPF, 1, i(gkNPoles)
          rireturn

          outs      aL*.85, aR*.85

kNdx      +=        (ftlen(giSpeedGraph)  /   (iLen * kr))

// scrubber

          if kNdx>ftlen(giSpeedGraph) then
          chnset    k(0), "PlayStop"
          turnoff
          endif

          endin

// vari/filter
          instr     6

          if gkPlayStop==0 then           // if play/stop is off (stop)...
          turnoff                         // turn off this instrument
          endif

          if strlen:i(gSfilepath)==0 then
          turnoff2  p1, 0, 0
          endif

iLen      filelen   gSfilepath
kNdx      init      0
kSpdGrph  tablei    kNdx, giSpeedGraph
kSpd      tablei    kSpdGrph, giSpeedScale, 1

kPortTime linseg    0, 0.001, 0.005

kFilt     table     kSpdGrph, giFiltScale, 1
kLPF      limit     kFilt * 2, 0, 1
kLPF      scale     (kLPF^gkShapeFilt), 14, gkBaseFilt
kLPF      limit     cpsoct(kLPF), 20, 20000
kLPF      portk     kLPF, kPortTime

kHPF      limit     (kFilt*2) - 1, 0, 1
kHPF      scale     (kHPF^(1/gkShapeFilt)), gkMaxFilt, 4
kHPF      limit     cpsoct(kHPF), 20, 20000
kHPF      portk     kHPF, kPortTime

          if gichans==1 then
aL        diskin2   gSfilepath, kSpd, 0, 0, 0, 4
aR        =         aL
          else
aL, aR    diskin2   gSfilepath, kSpd, 0, 0, 0, 4
          endif

          if changed(gkNPoles)==1 then
          reinit    REINIT_FILTER1
          endif
REINIT_FILTER1:
aL        clfilt    aL, kLPF, 0, i(gkNPoles)
aR        clfilt    aR, kLPF, 0, i(gkNPoles)

aL        clfilt    aL, kHPF, 1, i(gkNPoles)
aR        clfilt    aR, kHPF, 1, i(gkNPoles)
          rireturn

          outs      aL*.85, aR*.85

kNdx      +=        (ftlen(giSpeedGraph)  /   (iLen * kr)) * kSpd

// scrubber

          if kNdx>ftlen(giSpeedGraph) then
          chnset    k(0), "PlayStop"
          turnoff
          endif

          endin

// Randomise
          instr     10

iLen      =         ftlen(giSpeedGraph)

kCnt      =         0
          while kCnt<iLen do

kRandom   jspline   gkRange, gkRate, gkRate
          tablew    kRandom+0.5, kCnt, giSpeedGraph

kCnt      +=        1
          od

          turnoff
          endin

// LFO
          instr     11

iLen      =         ftlen(giSpeedGraph)

kCnt      =         0
          while kCnt<iLen do

kLFO      oscili    gkRange, (gkRate-0.7)/4, -1, rnd(1)
          tablew    kLFO+0.5, kCnt, giSpeedGraph

kCnt      +=        1
          od

          turnoff
          endin

// Follow
          instr     12

iLen      =         ftlen(gitableL)

iLookahead =         0.005

kCnt      =         0
          while kCnt<iLen do

aSig      tablei    a(kCnt) - (i(gkListenAhead) * sr * 0.1), gitableL
aFollow   follow2   aSig, gkAttack, gkRelease
aFollow   limit     (aFollow^gkFollowShape)*(gkFollowSens*4), 0, 1
          tablew    aFollow, a(kCnt) * ftlen(giSpeedGraph)/ftlen(gitableL), giSpeedGraph

kCnt      +=        1
          od

          turnoff
          endin

// Trigger
          instr     13

iLen      =         ftlen(gitableL)

kCnt      =         0
          while kCnt<iLen do

aL        tablei    a(kCnt) - (i(gkListenAheadTrig) * sr * 0.1), gitableL
aR        tablei    a(kCnt) - (i(gkListenAheadTrig) * sr * 0.1), gitableL
aSig      sum       aL, aR

kWait     init      0

aFollow   follow2   aSig, 0.001, 50
kRMS      downsamp  aFollow
kThresh   scale     expcurve:k(gkAttack, 8), 0.02, 0.001
kDelRMS   vdel_k    kRMS, gkTimeTrig, 0.2
kTrig     trigger   kRMS - kDelRMS, gkThreshTrig, 0

kTrig     init      1

          if kTrig==1 && kWait>gkWaitTrig then
kVal      random    0.5 - (gkSensTrig * 0.5), 0.5 + (gkSensTrig * 0.5)
kWait     =         0
          endif
kTrig     =         0
// aFollow follow2 aSig, gkAttack, gkRelease
// aFollow limit   (aFollow^gkFollowShape)*gkFollowSens, 0, 1
          tablew    kVal, kCnt * ftlen(giSpeedGraph)/ftlen(gitableL), giSpeedGraph

kCnt      +=        1
kWait     +=        1
          od

          turnoff
          endin

// record
          instr     1000
a1, a2    monitor
SHome     chnget    "USER_HOME_DIRECTORY"
// ilen           strlen    gSfilepath                     ; Derive string length.
// SOutputName    strsub    gSfilepath,0,ilen-4            ; Remove ".wav"
SOutputName strcat    SHome, "/ScrubberPlayer" // Add suffix
iDate     date
SDate     sprintf   "%i", iDate
SOutputName strcat    SOutputName, SDate  // Add date
SOutputName strcat    SOutputName, ".wav" // Add extension
          fout      SOutputName, 8, a1, a2

          if active:k(1+i(gkMode))==0 && timeinstk()>1 then
          chnset    k(0), "RecOut"
          turnoff
          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
