<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-grain-morph-modern.csd: Morph Between Four Grain Presets
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 0)  // FUNCTION TABLE USED TO STORE DATA FOR PRESET 1
Tab2@global:i = ftgen(2, 0, 8, -2, 0)  // FUNCTION TABLE USED TO STORE DATA FOR PRESET 2
Tab3@global:i = ftgen(3, 0, 8, -2, 0)  // FUNCTION TABLE USED TO STORE DATA FOR PRESET 3
Tab4@global:i = ftgen(4, 0, 8, -2, 0)  // FUNCTION TABLE USED TO STORE DATA FOR PRESET 4
Tab99@global:i = ftgen(99, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)
Tab100@global:i = ftgen(100, 0, 512, 20, 2)  // HANNING WINDOW
Tab101@global:i = ftgen(101, 0, 512, 7, 0, 12, 1, 500, 0)  // PERCUSSIVE - STRAIGHT SEGMENTS
Tab102@global:i = ftgen(102, 0, 512, 5, .00001, 12, 1, 500, .00001)  // PERCUSSIVE - EXPONENTIAL SEGMENTS
Tab103@global:i = ftgen(103, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0)  // GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
Tab104@global:i = ftgen(104, 0, 512, 7, 0, 500, 1, 12, 0)  // REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
Tab105@global:i = ftgen(105, 0, 131072, 5, .00001, 130048, 1, 1024, .00001)  // REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

// fltk interface code
// label              | width | height | x | y

// switches                                      on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                    // On/Off
gSyncCPS@global:k init 0                  // Sync Start Phase to CPS
gIntegerLoc@global:k init 0               // Start All Grains at Integer Location
gLessZero@global:k init 0                 // Ignore Grains Starting at Phase<0
gInterp@global:k init 0                   // Interpolate Window
gNoInterp@global:k init 0                 // No Interpolate Waveform
gFreqCont@global:k init 0                 // Continual Freq. Modification
gSkipInit@global:k init 0                 // Skip Initialisation

// number display boxes  width | height | x | y

// sliders          min    |    max   | exp | type |   disp   | width | height |  x   |  y
gamp@global:k init 0.2                    // Amplitude, 0 to 1
gdur@global:k init 0.25                   // Grain Duration (ms.) *, .001 to 2
gpch@global:k init 1                      // Pitch *, .016125 to 16
gfmd@global:k init 0                      // Pitch Offset *, 0 to 2
gdens@global:k init 5                     // Density *, 1 to 500
gphs@global:k init 0.45                   // Grain Phase *, 0 to 1
gpmd@global:k init 0.0055                 // Grain Phase Random Offset *, 0 to 1
gfrpow@global:k init 0                    // Distribution of Random Frequency Variation, -2 to 2
gprpow@global:k init 0                    // Distribution of Random Phase Variation, -2 to 2
gseedL@global:k init 0                    // , 0 to 2147483646
gseedR@global:k init 0                    // Seed Value L/R, 0 to 2147483646
// FLsetAlign ialign, ihandle

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gmaxolap@global:k init 600                // Maximum Overlaps, 1 to 1000
gwfn@global:k init 1                      // Grain Envelope, 1 to 6
// text boxes                                            type | font | size | width | height | x | y

// initial values of sliders
// opcode  value | handle

// morphing panel

// switches                                 on | off | type | width | height | x | y | opcode | ins | starttim | dur | 4
gnull@global:k init 0
gnull init 0
gnull init 0
gnull init 0
gnull init 0                              // Load
gnull init 0                              // Save

// outx,outy,ihandlex,ihandley fljoy label | minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x |  y
gkx@global:k init 0
gky@global:k init 0

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel
// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0                 // File Open
grecord@global:k init 0                   // Record

// end of fltk interface code
gDataTypeFlag@global:i = 1                // 0=binary non-zero=text - this defines the data type in the file saved to subsequently loaded from disk
instr 1
  if gOnOff == 0 then                     // sense fltk on/off switch
  turnoff                                 // turn this instrument off immediately
  endif                                   // end of conditional branching
  kSwitch:k = changed(gmaxolap, gseedL, gseedR, gSyncCPS, gIntegerLoc, gLessZero, gInterp, gNoInterp, gFreqCont, gFreqCont, gSkipInit, gwfn)
  if kSwitch=1 then                       // if i-rate variable change trigger is '1'...
  reinit START                            // begin a reinitialisation pass from label 'start'
  endif                                   // end of conditional branching
START:                                    // label
  ifn:i = 99                              // source sound/waveform function table
  kpitch:k = (sr * gpch) / ftlen(ifn)     // MATHEMATICALLY REINTERPRET USER INPUTTED PITCH RATIO VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE - ftlen(x) FUNCTION RETURNS THE LENGTH OF A FUNCTION TABLE (no. x), REFER TO MANUAL FOR MORE INFO.
  maxovr:i = i(gmaxolap)                  // maximum number of overlaps
  kphs:k = gphs * (nsamp(ifn) / ftlen(ifn)) // MATHREMATICALLY REINTERPRET USER INPUTTED PHASE VALUE INTO A FORMAT THAT IS USABLE AS AN INPUT ARGUMENT BY THE grain3 OPCODE
  imode:i = i(gSyncCPS) + i(gIntegerLoc) + i(gLessZero) + i(gInterp) + i(gNoInterp) + i(gFreqCont) + i(gFreqCont) + i(gSkipInit) // sum the mode button outputs
  SigL:a = grain3(kpitch, kphs, gfmd, gpmd, gdur, gdens, maxovr, ifn, i(gwfn) + 99, gfrpow, gprpow, i(gseedL), int(imode))
  SigR:a = grain3(kpitch, kphs, gfmd, gpmd, gdur, gdens, maxovr, ifn, i(gwfn) + 99, gfrpow, gprpow, i(gseedR), int(imode))
  rireturn
  outs (SigL * gamp) * 6.2, (SigR * gamp) * 6.2
  ktrigger:k = changed(gkx, gky)
  if ktrigger != 1 kgoto SKIP
  // a text macro is defined that provides the code that will be used to derive a value for each parameter governed by the presets
  // this code will be repeated for each parameter so to use a macro greatly reduces the amount of code needed, particularly if a large number of parameters are needed
  // start of text macro

  // end of text macro
  // create an iteration of the 'morph' code macro
  dens1:k = table:k(0, 1)
  dens2:k = table:k(0, 2)
  dens3:k = table:k(0, 3)
  dens4:k = table:k(0, 4)
  densXTop:k = ntrpol:k(dens1, dens2, gkx)
  densXBot:k = ntrpol:k(dens3, dens4, gkx)
  dens:k = ntrpol:k(densXBot, densXTop, gky)
  dur1:k = table:k(1, 1)
  dur2:k = table:k(1, 2)
  dur3:k = table:k(1, 3)
  dur4:k = table:k(1, 4)
  durXTop:k = ntrpol:k(dur1, dur2, gkx)
  durXBot:k = ntrpol:k(dur3, dur4, gkx)
  dur:k = ntrpol:k(durXBot, durXTop, gky)
  pch1:k = table:k(2, 1)
  pch2:k = table:k(2, 2)
  pch3:k = table:k(2, 3)
  pch4:k = table:k(2, 4)
  pchXTop:k = ntrpol:k(pch1, pch2, gkx)
  pchXBot:k = ntrpol:k(pch3, pch4, gkx)
  pch:k = ntrpol:k(pchXBot, pchXTop, gky)
  fmd1:k = table:k(3, 1)
  fmd2:k = table:k(3, 2)
  fmd3:k = table:k(3, 3)
  fmd4:k = table:k(3, 4)
  fmdXTop:k = ntrpol:k(fmd1, fmd2, gkx)
  fmdXBot:k = ntrpol:k(fmd3, fmd4, gkx)
  fmd:k = ntrpol:k(fmdXBot, fmdXTop, gky)
  phs1:k = table:k(4, 1)
  phs2:k = table:k(4, 2)
  phs3:k = table:k(4, 3)
  phs4:k = table:k(4, 4)
  phsXTop:k = ntrpol:k(phs1, phs2, gkx)
  phsXBot:k = ntrpol:k(phs3, phs4, gkx)
  kphs = ntrpol:k(phsXBot, phsXTop, gky)
  pmd1:k = table:k(5, 1)
  pmd2:k = table:k(5, 2)
  pmd3:k = table:k(5, 3)
  pmd4:k = table:k(5, 4)
  pmdXTop:k = ntrpol:k(pmd1, pmd2, gkx)
  pmdXBot:k = ntrpol:k(pmd3, pmd4, gkx)
  pmd:k = ntrpol:k(pmdXBot, pmdXTop, gky)
SKIP:
endin

instr 11                                  // save data to a function table, this instrument is activated each time a blue corner button is pressed
  tablew i(gdens), 0, p4                  // parameter value is written to its own unique location in the function table for that preset
  tablew i(gdur), 1, p4                   // parameter value is written to its own unique location in the function table for that preset
  tablew i(gpch), 2, p4                   // parameter value is written to its own unique location in the function table for that preset
  tablew i(gfmd), 3, p4                   // parameter value is written to its own unique location in the function table for that preset
  tablew i(gphs), 4, p4                   // parameter value is written to its own unique location in the function table for that preset
  tablew i(gpmd), 5, p4                   // parameter value is written to its own unique location in the function table for that preset
endin

instr 21                                  // LOAD DATA FROM STORED TEXT FILES, THIS INSTRUMENT IS ACTIVATED BRIEFLY WHENEVER THE GREEN 'Load' BUTTON IS PRESSED
  ftload "Preset1.txt", gDataTypeFlag, 1  // load file to function table
  ftload "Preset2.txt", gDataTypeFlag, 2  // load file to function table
  ftload "Preset3.txt", gDataTypeFlag, 3  // load file to function table
  ftload "Preset4.txt", gDataTypeFlag, 4  // load file to function table
endin

instr 31                                  // SAVE DATA TO TEXT FILES STORED ON DISK, THIS INSTRUMENT IS ACTIVATED BRIEFLY WHENEVER THE RED 'Save' BUTTON IS PRESSED
  ftsave "Preset1.txt", gDataTypeFlag, 1  // function table is saved as a text file (file extension could be anything or nothing but making it a text file makes it easy to open and examine and possibly alter - for this, data type flag should be non-zero)
  ftsave "Preset2.txt", gDataTypeFlag, 2  // function table is saved as a text file (file extension could be anything or nothing but making it a text file makes it easy to open and examine and possibly alter - for this, data type flag should be non-zero)
  ftsave "Preset3.txt", gDataTypeFlag, 3  // function table is saved as a text file (file extension could be anything or nothing but making it a text file makes it easy to open and examine and possibly alter - for this, data type flag should be non-zero)
  ftsave "Preset4.txt", gDataTypeFlag, 4  // function table is saved as a text file (file extension could be anything or nothing but making it a text file makes it easy to open and examine and possibly alter - for this, data type flag should be non-zero)
endin

instr 99                                  // recording instrument
  if grecord=1 then                       // IF 'Record' switch is on...
  aL:a, aR:a monitor
  // OPCODE FILENAME                    | FORMAT | OUT1  | OUT2 etc...
  endif
endin
</CsInstruments>
<CsScore>
// Note that function tables will need to be enlarged if more that 8 parameters are to be included in the presets

// THE SOUND FILE USED IN THE GRANULATION
// Num | init_time | size | gen_routine | file_path | in_skip | format | channel

// GRAIN ENVELOPE WINDOW FUNCTION TABLES:

i 1 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR (ALSO KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
