<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-live-sndwarp-modern.csd: Sndwarp on a Live Input
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label          | width | height | x | y

// borders     type | font | size | width | height | x | y

// counters       min | max | STEP1 | STEP2 | type | width | height | x  | y  | opcode
golap@global:k init 10                           // Number of Overlaps, 1 to 200
gwfn@global:k init 1                             // Grain Envelope:, 1 to 6
gmonostereo@global:k init 1                      // mono, 1 to 3

// switches                           on | off | type | width | height | x | y | opcode
gbalance@global:k init 0                         // Balance
gclip@global:k init 1                            // clip
gpch2uni@global:k init 0                         // to unison
gfreeze@global:k init 0                          // freeze
// set button 'on' colours to yellow

// number display boxes  width | height | x | y

// sliders                  min |  max  | exp | type |   disp   | width | height | x   | y
gInGain@global:k init 0.5                        // Input Gain, 0 to 1
gamp@global:k init 0.7                           // Output Gain, 0 to 1
gmix@global:k init 1                             // Dry/Wet Mix, 0 to 1
gwsize@global:k init 7000                        // Window (Grain) Size in samples (i-rate), 1 to sr*2
grnd@global:k init 1000                          // Window (Grain) Size Randomization Factor (i-rate), 0 to 10000
gpch@global:k init 1                             // Pitch Ratio, 0.01 to 8
gdly@global:k init 0                             // Range (seconds), 0 to 5
gbeta@global:k init 1                            // Distribution Shape (Uniform - Linear - Exponential), 1 to 16
gfback@global:k init 0                           // Feedback (caution!), 0 to 1
gManPtrPort@global:k init 0.5                    // Portamento, 0 to 1
gManPtr@global:k init 0                          // Manual Pointer Offset, -1 to 0

// initialisation of sliders and counters

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gbuffer@global:i = ftgen(0, 0, 1048576, 2, 0)    // Buffer table. Roughly 23 seconds duration.
gbufferR@global:i = ftgen(0, 0, 1048576, 2, 0)   // right channel
// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 131072, 9, 0.5, 1, 0) // half sine
gwfn2@global:i = ftgen(0, 0, 131072, 7, 0, 3072, 1, 128000, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 131072, 5, 0.001, 3072, 1, 128000, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 131072, 7, 0, 128000, 1, 3072, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 131072, 5, 0.001, 128000, 1, 3072, 0.001) // reverse percussive - exponential segments
instr 1
  ain:a = diskin2:a("fox.wav", 1, 0, 1)          // the live input
  ain = ain * gInGain
  outch 1, ain * (1 - gmix)
  FBackSig:a, FBackSigR:a init 0                 // audio feedback signal (initialised for first performance iteration)
  FBackSig = dcblock2(FBackSig)                  // filter dc offset from feedback signal
  if gclip == 1 then                             // if clip switch is on...
  FBackSig = clip(FBackSig, 0, 0dbfs)            // clip feedback signal at maximum amplitude using bram de jong method
  if gmonostereo == 3 then                       // and if stereo in/out mode is also chosen
  FBackSigR = clip(FBackSigR, 0, 0dbfs)          // clip right channel feedback signal
  endif
  endif
  phsW:a = phasor:a((sr * (1 - gfreeze)) / ftlen(gbuffer)) // pointer 0 - 1 ;create a moving phase value that will be used to point to locations in a function table where input audio signal will be written

  if gfreeze == 0 then
  tablew ain + FBackSig, phsW, gbuffer, 1        // write input audio to table
  endif

  if gmonostereo == 3 then                       // if stereo in/out mode has been chosen...
  aR:a = diskin2:a("fox.wav", 1, 0, 1)           // the live input
  aR = aR * gInGain                              // rescale its amplitude with 'Input Gain' slider
  if gfreeze == 0 then
  tablew aR + FBackSigR, phsW, gbufferR, 1       // write right channel audio input audio to table
  endif
  outch 2, aR * (1 - gmix)
  else
  outch 2, ain * (1 - gmix)
  endif
  porttime:k = linseg:k(0, 0.001, 0.03)          // portamento time. Rises quickly from zero to a held value.
  kpch:k = portk(gpch, porttime)                 // Apply portamento smoothing to changes made to the pitch multiplier
  apch:a = interp(kpch)                          // interpolate pitch multiplier variable to create an a-rate version. This will produce higher quality results when pitch is modulated.
  ManPtr:k = portk(gManPtr, porttime * 10 * gfreeze * gManPtrPort)
  trig:k = changed(gwsize, grnd, golap, gwfn)    // if any of the list of input args. change, generate a trigger impulse (momentary '1'). The input args are all i-rate in sndwarp so reinitialisation will be required for their changes to register.
  if trig == 1 then                              // if a trigger hass been generated...
  reinit UPDATE_SNDWARP                          // ... begin a reinitialisation pass from the given label
  endif
UPDATE_SNDWARP:                                  // a label. Reinitialisation begins from here.
  imode:i = 1                                    // sndwarp mode. (1=pointer mode, timestretch mode not so useful in a live audio in application)
  beg:i = 0                                      // point in the function table from which to begin reading audio (0=beginning)
  wsize:i = i(gwsize)                            // window (grain) size in samples
  irnd:i = i(grnd)                               // window (grain) size randomisation bandwidth in samples
  olap:i = i(golap)                              // number of grain overlaps
  RndDly:k = betarand:k(gdly, 1, gbeta)          // random grain delay time
  MaxDur:i = (wsize + irnd) / sr                 // maximum grain duration in seconds
  TransComp:k = limit:k(MaxDur * (gpch - 1), 0, ftlen(gbuffer) / sr)
  kdelay:k = (TransComp + RndDly) / (ftlen(gbuffer) / sr) // delay time required when reading grains from the function table
  if gfreeze == 1 then
  kdelay = kdelay + (sr / (ftlen(gbuffer)) * 1.75 * wsize / sr) // if freeze mode is active regress the read pointer a small amount
  endif
  phsR:a = wrap:a(phsW - kdelay + ManPtr, 0, 1)  // location from which to read grain. This is always directly related to the poistion of the write pointer.
  wfn:i = gwfn1 + i(gwfn) - 1                    // Grain amplitude windowing shape
  sig:a, ac:a sndwarp 1, phsR * (ftlen(gbuffer) / sr), apch, gbuffer, beg, wsize, irnd, olap, wfn, imode
  if gbalance == 1 then                          // if 'balance switch is on...
  sig = balance(sig, ac)                         // ... amplitude balance the signal
  endif
  if gmonostereo == 1 then                       // if 'mono' mode seleced...
  FBackSig = sig * gfback                        // create feedback signal for next iteration. (This will be written into the function table along with the live audio in.)
  aR = sig
  elseif gmonostereo == 2 then                   // or if 'stereo out' mode
  aR, acR:a sndwarp 1, phsR * (ftlen(gbuffer) / sr), apch, gbuffer, beg, wsize, irnd, olap, wfn, imode
  if gbalance == 1 then
  aR = balance(aR, acR)
  endif
  FBackSig = (sig + aR) * gfback                 // create feedback signal, a mixture of the left and right sndwarp output channels
  else                                           // otherwise 'stereo in/out' mode
  aR, acR sndwarp 1, phsR * (ftlen(gbufferR) / sr), apch, gbufferR, beg, wsize, irnd, olap, wfn, imode
  if gbalance == 1 then
  aR = balance(aR, acR)
  endif
  FBackSig = sig * gfback                        // left channel feedback signal
  FBackSigR = aR * gfback                        // right channel feedback signal
  endif
  rireturn                                       // return from reinitialisation
  outs (sig * gamp * gmix) * 0.34, (aR * gamp * gmix) * 0.34 // send audio to outputs
endin

instr 99                                         // Update GUI labels
  wfn:i = i(gwfn)                                // window shape choice
  if wfn == 1 then
  Slabel:S = "Half Sine"
  elseif wfn == 2 then
  Slabel = "Percussive (linear segments)"
  elseif wfn == 3 then
  Slabel = "Percussive (exponential segments)"
  elseif wfn == 4 then
  Slabel = "Gate"
  elseif wfn == 5 then
  Slabel = "Reverse Percussive (linear segments)"
  elseif wfn == 6 then
  Slabel = "Reverse Percussive (exponential segments)"
  endif

  monostereo:i = i(gmonostereo)                  // mono/stereo mode choice
  if monostereo == 1 then
  Slabel2:S = "mono"
  elseif monostereo == 2 then
  Slabel2 = "stereo out"
  else
  Slabel2 = "stereo in/out"
  endif

endin

instr 100
endin

instr 101                                        // reset manual pointer when freeze is unfrozen
  ktrigger:k = trigger(gfreeze, 0.5, 1)
endin
</CsInstruments>
<CsScore>
i 1   0 36  // live sndwarp instrument
i 101 0 36
e
</CsScore>
</CsoundSynthesizer>
