<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-pvs-buffer-delays-modern.csd: A Delay for Every Bin
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                   | width | height | x | y
// switches        on | off | type | width | height | x | y | opcode | ins | starttim | dur
gOnOff@global:k init 1                      // On/Off
gWriteEnable@global:k init 1                // Write To Buffer
gFreeze@global:k init 0                     // Freeze
gSyncToWrite@global:k init 0                // Sync to Write
gPhaseOSzero@global:k init 0                // Set To Zero
gZeroPch@global:k init 0                    // Set To Zero

// number display boxes  width | height | x | y

// sliders              min     | max | exp | type |     disp    | width | height | x   | y
gInGain@global:k init 1                     // Input Gain, 0 to 1
gbuflen@global:k init 1                     // Buffer Length (i-rate), 0.02 to 20
gphrange@global:k init 1                    // Read Phasor Range, 0 to 1
gspeed@global:k init 0                      // Read Phasor Speed, -5 to 5
gPhOffset@global:k init 0                   // Read Phasor Offset, -1 to 1
gscal@global:k init 0                       // Pitch Rescale (octaves), -2 to 2
gfbratio@global:k init 0                    // Feedback Ratio, 0 to 1.5
gdirect@global:k init 0                     // Direct, 0 to 1
gOutGain@global:k init 1                    // Output Gain, 0 to 1
gwrite@global:k init 0                      // Write Pointer, 0 to 20
gread@global:k init 0                       // Read Pointer, 0 to 20

// initialisation of sliders

// borders    itype, ifont, isize, iwidth, iheight, ix, iy

// general_text_settings   size | font |  align | red | green | blue

// button banks         type | numx | numy | width | height | x | y | opcode
gFFTattributes@global:k init 1
gDelayA@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes      type | font | size | width | height | x |  y

// text boxes          type | font | size | width | height | x |  y

// set initial values for sliders  |value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

gFFTattributes0@global:i = ftgen(1, 0, 4, -2, 512, 256, 1024, 1)
gFFTattributes1@global:i = ftgen(2, 0, 4, -2, 1024, 256, 1024, 1)
gFFTattributes2@global:i = ftgen(3, 0, 4, -2, 2048, 256, 2048, 1)
gFFTattributes3@global:i = ftgen(4, 0, 4, -2, 2048, 128, 2048, 1)
gFFTattributes4@global:i = ftgen(5, 0, 4, -2, 4096, 128, 4096, 1)
// fsig1  pvsanal ain,     2048,      256,      2048,      1 ;CREATE fsig FROM AUDIO INPUT
gphasor@global:i = ftgen(0, 0, 65536, 7, 0, 65536, 1) // wave shape for a moving phase pointer
gfta@global:i = ftgen(0, 0, 4097, -7, 5, 4096, 0)
gftf@global:i = ftgen(0, 0, 4097, -7, 0, 4096, 5)
// gifta ftgen 0,0,4097,-21,1,1
// giftf ftgen 0,0,4097,-21,1,1
instr 1
  if gOnOff=0 then                          // if on/off switch is set to 'off'...
  turnoff                                   // turn this instrument off
  endif                                     // end of conditional branching
  kSwitch:k = changed(gFFTattributes, gbuflen) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then
  reinit UPDATE
  endif
UPDATE:
  feedback:a init 0                         // initialise feedback signal (for first pass)
  // ain  inch 1  ;READ AUDIO FROM 1ST INPUT CHANNEL (LEFT)
  ain:a, aR:a diskin "ClassicalGuitar.wav", 1, 0, 1
  ain = ain * gInGain                       // SCALE INPUT WITH 'Input Gain' SLIDER
  ain = ain + feedback                      // add feedback signal to input signal
  buflen:i = i(gbuflen)                     // create i-rate version of buffer length

  FFTsize:i = table:i(0, i(gFFTattributes) + 1)
  overlap:i = table:i(1, i(gFFTattributes) + 1)
  winsize:i = table:i(2, i(gFFTattributes) + 1)
  wintype:i = table:i(3, i(gFFTattributes) + 1)
  fsig1:f = pvsanal(ain, FFTsize, overlap, winsize, wintype) // analyse the audio signal that was created in instrument 1. output an f-signal.
  if gWriteEnable=1 then
  buffer:i, time:k pvsbuffer fsig1, buflen  // buffer fsig
  endif
  handle:k init buffer                      // initialise handle to buffer
  if gSyncToWrite=0 then
  aread:a = osciliktp(gspeed / buflen, gphasor, gPhOffset) // create moving pointer to read from buffer
  kread:k = downsamp(aread)                 // DOWNSAMPLE BUFFER TO K-RATE, pvsbufread ONLY ACCEPTS A K-RATE POINTER
  kread = kread * gphrange * buflen         // rescale read pointer with phasor range slider
  elseif gSyncToWrite=1 then
  kread = time                              // sync to write pointer
  kread = kread + (gPhOffset * buflen)      // add phase offset and scale according to buffer length
  kread = wrap:k(kread, 0, buflen)          // wrap-around read pointer value to prevent out of range values
  endif
  fsig2:f = pvsbufread2(kread, handle, gfta, gftf) // read buffer
  scal:k = cpsoct(gscal + 8) / cpsoct(8)    // create pitch rescaling variable
  // output  opcode  input | rescale_value | formant_mode |   gain
  fsig3:f = pvscale(fsig2, scal)            // RESCALE THE FREQUENCY VALUES ACCORDING TO THE INPUT ARGUMENT gkscal.
  aresyn:a = pvsynth(fsig3)                 // resynthesize the f-signal as an audio signal
  feedback = dcblock2(aresyn * gfbratio)    // create feedback signal for next pass through the code (and block DC offset)
  aout:a = (aresyn * gOutGain * 2) + (ain * gdirect) // create output signal
  outs aout, aout
  ktrigger:k = metro(20)

  rireturn
endin

instr 2                                     // freeze pointer
  // this instrument freezes pointer movement by simply setting read pointer frequency to zero
endin

instr 3                                     // set read pointer phase offset to zero
endin

instr 4                                     // set pitch rescale to zero
endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
