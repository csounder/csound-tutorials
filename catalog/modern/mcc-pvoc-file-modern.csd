<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvoc-file-modern.csd: Pvoc: Pitch and Time from a File
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 0, 256, 1, 256, 1)  // 50% THRESHOLD SHARP GATING
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .001)  // INVERT AMPLITUDES

gExp2@global:i = ftgen(1000, 0, 129, -25, 0, 0.5, 128, 2.0) // table for exp slider

instr 1                                 // gui and create a continuous moving phase value with a global variable output

  Sfile_new:S = strcpy("")              // init to empty string

  trig:k = metro(10)
  if (trig == 1) then
  gporttime@global:k init 0.518         // Portamento amount, 0 to 1
  pch:k init 0.646                      // Pitch, 0 to 1
  gpch@global:k = tablei:k(pch, gExp2, 1)

  gptr@global:k init 0.5                // Pointer
  gspeed@global:k init 0.98             // Speed
  goutgain@global:k init 0.716          // Amplitude

  gptrswitch@global:k init 1            // Pointer switch
  gextractmode@global:k init 0          // Extract mode
  gfreqlim@global:k init 0              // Frequency limit, 0 to 20
  ggatefn@global:k init 1               // Gating function
  gspec@global:k init 0                 // Spec envelope

  gSfile@global:S = "loop.pvx"          // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  file:k = strcmpk(Sfile_new, Sfile_old)
  gfile@global:k = abs(file)
  endif

  if gfile=1 then
  reinit NEW_FILE                       // gkfile = 1 if the file have changed
  endif
NEW_FILE:
  gfilelen@global:i = filelen(gSfile)
  gphs@global:k = phasor:k(gspeed / gfilelen)
  rireturn
endin

instr 2                                 // pvoc INSTRUMENT
  iporttime:i = 0.1                     // define a value for portamento time (this will be used to smooth fltk slider movements)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // define a ramping up, k-rate function that will be used for portamento time (based on the i-rate value defined in the previous line). ramping up this value from zero prevents variable from sliding up to their required initial values each time the instrument is restarted.
  kporttime = kporttime * gporttime     // SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
  ptr:k = portk(gptr, kporttime)        // APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkptr'. A NEW VARIABLE CALLED 'kptr' IS OUTPUTTED.
  pch:k = portk(gpch, kporttime)        // APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkpch'. A NEW VARIABLE CALLED 'kpch' IS OUTPUTTED.
  kSwitch:k = changed(gspec, gptrswitch, gextractmode, gfreqlim, ggatefn, gfile) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                     // if i-rate variable change trigger is '1'...
  reinit START                          // begin a reinitialisation pass from label 'start'
  endif

START:
  filelen1:i = filelen(gSfile)          // derive the total duration of the original sound file from the analysis file
  ptr = ptr * filelen1                  // REDEFINE THE VARIABLE 'kptr' TAKING INTO ACCOUNT THE ACTUAL DURATION OF THE ORIGINAL SOUND FILE (ifilelen)
  kphs:k = phasor:k(gspeed / filelen1)  // define a moving phase value the frequency of which is directly proportional to the speed defined by the fltk slider and inversely proportional to the duration of the original sound file
  kphs = kphs * filelen1                // rescale the amplitude of the moving phase value according to the duration of the original sound file
  ptr = (gptrswitch == 0 ? ptr : kphs)  // CHECK TO SEE WHICH POINTER MODE HAS BEEN SELECTED AND DEFINE THE FINAL VALUE OF 'kptr' ACCORDINGLY

  // output opcode required input args         |optional input args...
  res:a = pvoc(ptr, pch, gSfile, i(gspec), i(gextractmode), i(gfreqlim), i(ggatefn))

  rireturn                              // return from reinitialisation pass to performance time passes
  outs res * goutgain, res * goutgain   // SEND pvoc OUTPUT TO THE OUTPUTS, SCALE USING GLOBAL AMPLITUDE VARIABLE
endin
</CsInstruments>
<CsScore>
// Gating functions used by pvoc (optional)

// INSTR | START | DURATION
i 1 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
i 2 0 12
</CsScore>
</CsoundSynthesizer>
