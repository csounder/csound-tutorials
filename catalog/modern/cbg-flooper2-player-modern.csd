<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-flooper2-player-modern.csd: Loop Player with Crossfades
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gichans   init      0
giReady   init      0
gSfilepath =         "808loop.wav"

gitableL  ftgen     1, 0, 2, 2, 0
gkTabLen  init      ftlen(gitableL)

          opcode    FileNameFromPath, S, S // Extract a file name (as a string) from a full path (also as a string)
Ssrc      xin                           // Read in the file path string
icnt      strlen    Ssrc                // Get the length of the file path string
LOOP:                                   // Loop back to here when checking for a backslash
iasc      strchar   Ssrc, icnt          // Read ascii value of current letter for checking
          if iasc==92 igoto ESCAPE      // If it is a backslash, escape from loop
          loop_gt   icnt, 1, 0, LOOP    // Loop back and decrement counter which is also used as an index into the string
ESCAPE:                                 // Escape point once the backslash has been found
Sname     strsub    Ssrc, icnt+1, -1    // Create a new string of just the file name
          xout      Sname               // Send it back to the caller instrument
          endop

          instr     1
gkmode    init      1                   // Looping mode, 1 to 3: Forward | Backward | Fwd./Bwd.
kLoopStart init      0                  // Start, 0 to 1
kLoopEnd  init      1                   // End, 0 to 1
kbeg      init      0                   // Beginning
klen      init      0                   // Length
kTrigSlid changed   kLoopStart, kLoopEnd
kTrigCAD  changed   kbeg, klen
          if kTrigSlid==1 then
gkLoopStart =         kLoopStart
gkLoopEnd =         kLoopEnd
          elseif kTrigCAD==1 then
gkLoopStart =         kbeg/gkTabLen
gkLoopEnd =         (kbeg+klen)/gkTabLen
          endif

gkLoopEnd limit     gkLoopEnd, gkLoopStart+0.01, 1 // limit loop end to prevent crashes
gkcrossfade init      0.01              // Fade, 0 to 1
gkinskip  init      0                   // Start in the file, 0 to 1
gkPlayStop init      0                  // Play/stop
gktranspose init      0                 // Transpose, -24 to 24
gkspeed   init      1                   // Speed, 0 to 4
gkPchBndRng init      2                 // Pitch bend, 0 to 24
gklevel   init      1                   // Level, 0 to 3

gSfilepath =         "808loop.wav"
kNewFileTrg changed   gSfilepath        // if a new file is loaded generate a trigger
          if kNewFileTrg==1 then        // if a new file has been loaded...
          event     "i", 99, 0, 0       // call instrument to update sample storage function table
          endif

ktrig     trigger   gkPlayStop, 0.5, 0  // if play button changes to 'play', generate a trigger
          schedkwhen ktrig, 0, 0, 2, 0, -1 // start instr 2 playing a held note

ktrig1    changed   gktranspose         // if 'transpose' button is changed generate a '1' trigger
ktrig2    changed   gkspeed             // if 'speed' button is changed generate a '1' trigger

          if ktrig1==1 then             // if transpose control has been changed...
          chnset    semitone(gktranspose), "speed" // set speed according to transpose value
          elseif ktrig2==1 then         // if speed control has been changed...
          chnset    log2(gkspeed)*12, "transpose" // set transpose control according to speed value
          endif
          endin

          instr     99                  // load sound file
gichans   filenchnls gSfilepath         // derive the number of channels (mono=1,stereo=2) in the sound file
gitableL  ftgen     1, 0, 0, 1, gSfilepath, 0, 0, 1
giFileLen filelen   gSfilepath          // derive the file duration
gkTabLen  init      ftlen(gitableL)     // table length in sample frames
          if gichans==2 then
gitableR  ftgen     2, 0, 0, 1, gSfilepath, 0, 0, 2
          endif
giReady   =         1                   // if no string has yet been loaded giReady will be zero

// write file name to GUI
Sname     FileNameFromPath gSfilepath   // Call UDO to extract file name from the full path

          endin

          instr     2                   // sample triggered by 'play/stop' button
          if gkPlayStop==0 then
          turnoff
          endif
ktrig     changed   gkmode
          if ktrig==1 then
          reinit    RESTART
          endif
RESTART:
          if giReady = 1 then           // i.e. if a file has been loaded
iAttTim   =         0                   // Attack time, 0 to 5
iRelTim   =         0.05                // Release time, 0.01 to 5
          if iAttTim>0 then             // is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0       // create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8             // remap amplitude value with a more natural curve
aenv      interp    kenv                // interpolate and create a-rate envelope
kporttime linseg    0, 0.001, 0.05      // portamento time function. (Rises quickly from zero to a held value.)
kspeed    portk     gkspeed, kporttime  // apply portamento smoothing to changes in speed
klevel    portk     gklevel, kporttime  // apply portamento smoothing to changes in level
kcrossfade =         0.01
istart    =         0
ifenv     =         0
iskip     =         0
          if gichans==1 then            // if mono...
a1        flooper2  klevel, kspeed, gkLoopStart*giFileLen, gkLoopEnd*giFileLen, gkcrossfade, gitableL, \
                      i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
          outs      a1*aenv, a1*aenv    // send mono audio to both outputs
          elseif gichans==2 then        // otherwise, if stereo...
a1        flooper2  klevel, kspeed, gkLoopStart*giFileLen, gkLoopEnd*giFileLen, gkcrossfade, gitableL, \
                      i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
a2        flooper2  klevel, kspeed, gkLoopStart*giFileLen, gkLoopEnd*giFileLen, gkcrossfade, gitableR, \
                      i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
          outs      a1*aenv, a2*aenv    // send stereo signal to outputs
          endif
          endif
          endin

          instr     3                   // sample triggered by midi note
icps      =         cpsmidinn(p4)       // read in midi note data as cycles per second
iamp      =         1*p5/127            // read in midi velocity (as a value within the range 0 - 1)
kPchBnd   =         0                   // Read in pitch bend
kPchBnd   *=        gkPchBndRng
iMidiRef  =         60                  // MidiRef, 0 to 127

          if giReady = 1 then           // i.e. if a file has been loaded
iAttTim   =         0                   // Attack time, 0 to 5
iRelTim   =         0.05                // Release time, 0.01 to 5
          if iAttTim>0 then             // is amplitude envelope attack time is greater than zero...
kenv      linsegr   0, iAttTim, 1, iRelTim, 0 // create an amplitude envelope with an attack, a sustain and a release segment (senses realtime release)
          else
kenv      linsegr   1, iRelTim, 0       // create an amplitude envelope with a sustain and a release segment (senses realtime release)
          endif
kenv      expcurve  kenv, 8             // remap amplitude value with a more natural curve
aenv      interp    kenv                // interpolate and create a-rate envelope
kporttime linseg    0, 0.001, 0.05      // portamento time function. (Rises quickly from zero to a held value.)
klevel    portk     gklevel, kporttime  // apply portamento smoothing to changes in level
kPchBnd   portk     kPchBnd, kporttime
kcrossfade =         0.01
istart    =         0
ifenv     =         0
iskip     =         0
          if gichans==1 then            // if mono...
a1        flooper2  klevel*iamp, (icps*semitone:k(kPchBnd))/cpsmidinn(iMidiRef), gkLoopStart*giFileLen, \
                      gkLoopEnd*giFileLen, gkcrossfade, gitableL, i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
          outs      a1*aenv, a1*aenv    // send mono audio to both outputs
          elseif gichans==2 then        // otherwise, if stereo...
a1        flooper2  klevel*iamp, (icps*semitone:k(kPchBnd))/cpsmidinn(iMidiRef), gkLoopStart*giFileLen, \
                      gkLoopEnd*giFileLen, gkcrossfade, gitableL, i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
a2        flooper2  klevel*iamp, (icps*semitone:k(kPchBnd))/cpsmidinn(iMidiRef), gkLoopStart*giFileLen, \
                      gkLoopEnd*giFileLen, gkcrossfade, gitableR, i(gkinskip)*giFileLen, i(gkmode)-1, ifenv, iskip
          outs      a1*aenv, a2*aenv    // send stereo signal to outputs
          endif
          endif

          endin
</CsInstruments>
<CsScore>
i 99 0 0  // read the sound file
i 1  0 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
