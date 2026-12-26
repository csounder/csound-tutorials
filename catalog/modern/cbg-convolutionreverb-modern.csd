<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-convolutionreverb-modern.csd: Convolution with Any Sound
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

// Author: Iain McCurdy (2012)

// giImpulse    ftgen    1,0,0,1,"stairwell.wav",0,0,0    ; load stereo file
gImpulse@global:i = ftgen(1, 0, 2, -2, 0)
gDisplay@global:i = ftgen(2, 0, ftlen(gImpulse), 2, 0)    // display table table
tableicopy 2, 1
gReady@global:k init 0

// reverse function table UDO
opcode tab_reverse(ifn:i):i
  TabLen:i = ftlen(ifn)
  TableRev:i = ftgen(ifn + 100, 0, -TabLen, -2, 0)
  icount:i = 0
loop:
  val:i = table:i(TabLen - icount - 1, ifn)
  tablew val, icount, TableRev
  loop_lt icount, 1, TabLen, loop
  xout TableRev
endop

// compress function table UDO
opcode tab_compress(ifn:i, CompRat:i, Curve:i):i
  TabLen:i = ftlen(ifn)
  TabLenComp:i = int(ftlen(ifn) * CompRat)
  TableComp:i = ftgen(ifn + 200, 0, -TabLenComp, -2, 0)
  AmpScaleTab:i = ftgen(ifn + 300, 0, -TabLenComp, -16, 1, TabLenComp, Curve, 0)
  icount:i = 0
loop:
  val:i = table:i(icount, ifn)
  AmpScale:i = table:i(icount, AmpScaleTab)
  tablew val * AmpScale, icount, TableComp
  loop_lt icount, 1, TabLenComp, loop
  xout TableComp
endop

// compress reverse function table UDO
opcode tab_compress_rev(ifn:i, CompRat:i, Curve:i):i
  TabLen:i = nsamp(ifn)
  TabLenComp:i = int(nsamp(ifn) * CompRat)
  TableComp:i = ftgen(ifn + 400, 0, -TabLenComp, -2, 0)
  AmpScaleTab:i = ftgen(ifn + 500, 0, -TabLenComp, -16, 1, TabLenComp, Curve, 0)
  icount:i = 0
loop:
  val:i = table:i(icount, ifn)
  AmpScale:i = table:i(icount, AmpScaleTab)
  tablew val * AmpScale, TabLenComp - icount - 1, TableComp
  loop_lt icount, 1, TabLenComp, loop
  xout TableComp
endop

opcode FileNameFromPath, S, S                             // Extract a file name (as a string) from a full path (also as a string)
  Ssrc:S xin                                              // Read in the file path string
  cnt:i = strlen(Ssrc)                                    // Get the length of the file path string
LOOP:                                                     // Loop back to here when checking for a backslash
  asc:i = strchar(Ssrc, cnt)                              // Read ascii value of current letter for checking
  if asc == 92 igoto ESCAPE                               // If it is a backslash, escape from loop
  loop_gt cnt, 1, 0, LOOP                                 // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                                   // Escape point once the backslash has been found
  Sname:S = strsub(Ssrc, cnt + 1, -1)                     // Create a new string of just the file name
  xout Sname                                              // Send it back to the caller instrument
endop
instr 1999                                                // the end
  event_i "e", 0, 30
endin

instr 1
  gSfilepath@global:S = "808loop.wav"
  NewFileTrg:k = changed(gSfilepath)                      // if a new file is loaded generate a trigger
  if NewFileTrg == 1 then                                 // if a new file has been loaded...
  event "i", 99, 0, 0                                     // call instrument to update sample storage function table
  endif

  if trigger:k(gReady, 0.5, 0) == 1 then                  // when a file is loaded for the first time do this conditional branch...
  event "i", 2, 0, 3600 * 24 * 7                          // start the convolution instrument
  endif
endin

instr 2                                                   // convolution reverb instrument

  FwdBwd:k init 0                                         // Forward
  resize:k init 0                                         // Normal
  mix:k init 0.25                                         // Mix, 0 to 1
  level:k init 0.4                                        // Level, 0 to 1
  CompRat:k init 1                                        // Size ratio, 0 to 1
  Curve:k init 0                                          // Curve, -8 to 8
  kskipsamples:k init 0                                   // In skip, 0 to 1
  DelayOS:k init 0                                        // Delay offset, -1 to 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1)                   // the live input
  inR:a = inL
  // ainL,ainR    diskin2    "808loop.wav",1,0,1    ;USE A SOUND FILE FOR TESTING
  inMix:a = sum:a(inL, inR)

  // create reversed tables
  rev:i = tab_reverse(gImpulse)

  SwitchStr:k = changed(gSfilepath)
  SwitchStr = delayk(SwitchStr, 1)
  kSwitch:k = changed(kskipsamples, FwdBwd, DelayOS, CompRat, Curve, resize) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  kSwitch += SwitchStr
  if kSwitch=1 then                                       // if i-rate variable is changed...
  reinit UPDATE                                           // BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
  endif                                                   // end of conditional branching
UPDATE:                                                   // label

  // create compressed tables
  comp:i = tab_compress(gImpulse, i(CompRat), i(Curve))

  // create compressed reversed tables
  comprev:i = tab_compress_rev(gImpulse, i(CompRat), i(Curve))

  plen:i = 1024                                           // buffer length (increase if experiencing performance problems, reduce in order to reduce latency)
  itab:i = gImpulse                                       // derive function table number of chosen table for impulse file
  irlen:i = nsamp(itab) * 0.5                             // derive the length of the impulse response in samples. divide by 2 as table is stereo.
  iskipsamples:i = nsamp(itab) * 0.5 * i(kskipsamples)    // derive inskip into impulse file. divide by 2 (multiply by 0.5) as all impulse files are stereo

  // forwards reverb
  if FwdBwd == 0 && resize == 0 then
  aL:a, aR:a ftconv inMix, itab, plen, iskipsamples, irlen // convolute input sound
  delL:a = delay(inL, abs((plen / sr) + i(DelayOS)))      // delay the input sound according to the buffer size
  delR:a = delay(inR, abs((plen / sr) + i(DelayOS)))      // delay the input sound according to the buffer size

  // backwards reverb
  elseif FwdBwd == 1 && resize == 0 then
  aL, aR ftconv inMix, rev, plen, iskipsamples, irlen     // convolute input sound
  delL = delay(inL, abs((plen / sr) + (irlen / sr) - (iskipsamples / sr) + i(DelayOS))) // delay the input sound according to the buffer size and the duration of the impulse file
  delR = delay(inR, abs((plen / sr) + (irlen / sr) - (iskipsamples / sr) + i(DelayOS))) // delay the input sound according to the buffer size and the duration of the impulse file

  // forwards compressed
  elseif FwdBwd == 0 && resize == 1 then
  aL, aR ftconv inMix, comp, plen, iskipsamples, irlen * i(CompRat) // convolute input sound
  delL = delay(inL, abs((plen / sr) + i(DelayOS)))        // delay the input sound according to the buffer size
  delR = delay(inR, abs((plen / sr) + i(DelayOS)))        // delay the input sound according to the buffer size

  // backwards compressed
  elseif FwdBwd == 1 && resize == 1 then
  aL, aR ftconv inMix, comprev, plen, iskipsamples, irlen * i(CompRat) // convolute input sound
  delL = delay(inL, abs((plen / sr) + ((irlen * i(CompRat)) / sr) - (iskipsamples / sr) + i(DelayOS))) // delay the input sound according to the buffer size and the duration of the impulse file
  delR = delay(inR, abs((plen / sr) + ((irlen * i(CompRat)) / sr) - (iskipsamples / sr) + i(DelayOS))) // delay the input sound according to the buffer size and the duration of the impulse file
  endif

  rireturn

  // create a dry/wet mix
  MixL:a = ntrpol:a(delL, aL * 0.1, mix)
  MixR:a = ntrpol:a(delR, aR * 0.1, mix)
  outs (MixL * level) * 0.56, (MixR * level) * 0.56

endin

instr 99                                                  // load sound file
  gImpulse = ftgen(1, 0, 0, 1, gSfilepath, 0, 0, 0)       // load stereo file
  gReady init 1                                           // if no string has yet been loaded giReady will be zero

  Sname:S = FileNameFromPath(gSfilepath)                  // Call UDO to extract file name from the full path

endin

// instr    99    ; load sound file
// Sname FileNameFromPath    gSfilepath                ; Call UDO to extract file name from the full path
// Smessage sprintfk "text(%s)",Sname
// chnset Smessage, "stringbox"
// endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 99   0 0  // read the sound file
i 1    0 40
</CsScore>
</CsoundSynthesizer>
