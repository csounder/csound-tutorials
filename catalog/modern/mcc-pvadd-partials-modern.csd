<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvadd-partials-modern.csd: Rebuild a Sound with an Oscillator Bank
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 0, 256, 1, 256, 1)  // 50% THRESHOLD SHARP GATING
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .001)  // INVERT AMPLITUDES
Tab99@global:i = ftgen(99, 0, 1024, 10, 1)  // SINE
Tab100@global:i = ftgen(100, 0, 1024, 7, 1, 512, 1, 0, -1, 512, -1)  // SQUARE
Tab101@global:i = ftgen(101, 0, 1024, 7, 1, 1024, -1)  // SAWTOOTH (UP)
Tab102@global:i = ftgen(102, 0, 1024, 7, 0, 256, 1, 512, -1, 256, 0)  // TRIANGLE WAVE

gExp8@global:i = ftgen(1000, 0, 129, -25, 0, 0.125, 128, 8.0) // table for exp slider

instr 1                                       // gui and create a continuous moving phase value with a global variable output

  Sfile_new:S = strcpy("")                    // init to empty string

  trig:k = metro(10)
  if (trig == 1) then
  gporttime@global:k init 0.498               // Portamento amount, 0 to 1
  kfmod:k init 0.606                          // Pitch, 0 to 1
  gfmod@global:k = tablei:k(kfmod, gExp8, 1)

  gtimpnt@global:k init 0.5                   // Pointer
  gspeed@global:k init 1                      // Speed
  gampscale@global:k init 0.55                // Amplitude

  gptrswitch@global:k init 1                  // Pointer switch
  gextractmode@global:k init 0                // Extract mode
  gfreqlim@global:k init 0                    // Frequency limit, 0 to 20
  ggatefn@global:k init 0                     // Gating function
  gbins@global:k init 280                     // Number of bins, 1 to 2000
  gbinoffset@global:k init 1                  // Bin offset, 0 to 100
  gbinincr@global:k init 1                    // Bin increment, 1 to 4
  gkfn@global:k init 2                        // Waveform

  gSfile@global:S = "loop.pvx"                // _Browse
  Sfile_old:S = strcpyk(Sfile_new)
  Sfile_new = strcpyk(gSfile)
  file:k = strcmpk(Sfile_new, Sfile_old)
  gfile@global:k = abs(file)
  endif

  if gfile=1 then
  reinit NEW_FILE                             // gkfile = 1 if the file have changed
  endif
NEW_FILE:
  gfilelen@global:i = filelen(gSfile)
  gphs@global:k = phasor:k(gspeed / gfilelen)
  rireturn
endin

instr 2                                       // pvadd INSTRUMENT
  iporttime:i = 0.1                           // define a value for portamento time (this will be used to smooth slider movements)
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // define a ramping up, k-rate function that will be used for portamento time (based on the i-rate value defined in the previous line). ramping up this value from zero prevents variable from sliding up to their required initial values each time the instrument is restarted.
  kporttime = kporttime * gporttime           // SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
  timpnt:k = portk(gtimpnt, kporttime)        // APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkptr'. A NEW VARIABLE CALLED 'kptr' IS OUTPUTTED.
  kfmod:k = portk(gfmod, kporttime)           // APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkpch'. A NEW VARIABLE CALLED 'kpch' IS OUTPUTTED.

  kSwitch:k = changed(gptrswitch, gextractmode, gfreqlim, ggatefn, gfile, gbins, gbinoffset, gbinincr, gkfn) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then                           // if i-rate variable change trigger is '1'...
  reinit START                                // begin a reinitialisation pass from label 'start'
  endif

START:
  timpnt = timpnt * gfilelen                  // REDEFINE THE VARIABLE 'kptr' TAKING INTO ACCOUNT THE ACTUAL DURATION OF THE ORIGINAL SOUND FILE (ifilelen)
  kphs:k = gphs * gfilelen                    // rescale the amplitude of the moving phase value according to the duration of the original sound file
  timpnt = (gptrswitch == 0 ? timpnt : kphs)  // CHECK TO SEE WHICH POINTER MODE HAS BEEN SELECTED AND DEFINE THE FINAL VALUE OF 'kptr' ACCORDINGLY

  // output opcode required input args               |optional input args...
  res:a = pvadd(timpnt, kfmod, gSfile, i(gkfn) + 99, i(gbins), i(gbinoffset), i(gbinincr), i(gextractmode), i(gfreqlim), i(ggatefn))
  rireturn                                    // return from reinitialisation pass to performance time passes
  outs (res * gampscale) * 2.2, (res * gampscale) * 2.2 // SEND pvoc OUTPUT TO THE OUTPUTS
endin
</CsInstruments>
<CsScore>
// Gating functions used by pvoc (optional)

// Functions used by pvadd in the resynthesis

// INSTR | START | DURATION
i 1 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
i 2 0 12
</CsScore>
</CsoundSynthesizer>
