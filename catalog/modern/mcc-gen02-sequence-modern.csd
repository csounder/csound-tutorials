<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen02-sequence-modern.csd: GEN02: Eight Notes in a Table
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 48, 50, 46, 48, 54, 53, 51, 42)
Tab2@global:i = ftgen(2, 0, 8, -2, 0.8, 0.37, 0.4, 0.7, 0.4, 0.8, 0.45, 0.5)
Tab3@global:i = ftgen(3, 0, 8, -2, 2, 2, 2, 1, 1, 2, 1, 1)

gsine@global:i = ftgen(0, 0, 4096, 10, 1)

// tables for note numbers, velocities and speeds **gentable and ftgen seems unreliable at the moment. Tables created in score instead.
// ginotes  ftgen 1,0, 8,-2, 48,50,46,48,54,53,51,42
// giamps  ftgen 2,0, 8,-2, 0.8 ,0.37,0.4 ,0.7 ,0.4 ,0.8 ,0.45,0.5
// gispeeds ftgen 3,0, 8,-2, 2,2,2,1,1,2,1,1

// function table numbers (tables created in score)
gnotes@global:i = 1
gamps@global:i = 2
gspeeds@global:i = 3

// udos
opcode scale_i(val:i, imax:i, imin:i):i       // i-rate version of the 'scale' opcode
  val = (val * (imax - imin)) + imin
  xout val
endop

opcode FreqShifter(ain:a, fshift:k, ifn:i):a  // frequency shifter
  // read in input arguments
  areal:a, aimag:a hilbert ain                // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  aFS:a = (mod1 - mod2)
  xout aFS                                    // send audio back to caller instrument
endop

instr 1                                       // play note sequence
  gtempo@global:k init 150                    // Tempo, 10 to 500
  stop:k init 0                               // stop
  gspeed@global:k init 1                      // initialise speed value (may be changed later in instrument 3)
  gdir@global:k = chnget:k("dir")
  gndx@global:i = 0                           // initialise index to the start of the sequence
  gnotecount@global:i = 0                     // initialise note counter (counts all the notes that have occured without wrapping)
  trig:k = metro((gtempo * gspeed) / 60)      // metronome
  schedkwhen trig * (1 - stop), 0, 0, 2, 0, -1 // trigger instr 2
endin

instr 2
  note:i = table:i(gndx, gnotes)              // read note number from table (range: 0 - 1)
  note = int(note)
  gnote@global:k init note                    // set global krate variable for note number
  amp:i = table:i(gndx, gamps)                // read amplitude from table (range: 0 - 1)
  gamp@global:k init amp                      // set global krate variable for amplitude
  speed:i = table:i(gndx, gspeeds)            // read speed from table (range: 0 - 1)
  speed = limit:i(speed, 1, 4)
  speed = int(speed)
  gspeed init speed                           // set global krate variable for speed
  dur:i = 1                                   // Duration, 0.1 to 4
  gkcf@global:k = expseg:k(note + (60 * amp), dur, note, 1, note) // create filter cutoff envelope
  filt:k init 0                               // Filter, -4 to 4
  gkcf = limit:k(cpsmidinn(gkcf + (12 * filt)), 20, 20000) // convert envelope from note number to CPS, shift up or down and limit to prevent out of range values

  bwd:i = 0                                   // Bwd, 0 to 1: off | on
  fwdbwd:i = 1                                // Fwd./bwd, 0 to 1: off | on
  fwd:i = 0                                   // Fwd, 0 to 1: off | on
  irnd:i = 0                                  // Random, 0 to 1: off | on
  freeze:i = 0                                // Freeze, 0 to 1: off | on
  stop:i = 0                                  // stop, 0 to 1: off | on
  if bwd == 1 then
  dir:i = 3
  elseif fwdbwd == 1 then
  dir = 2
  elseif fwd == 1 then
  dir = 1
  elseif irnd == 1 then
  dir = (int(random:i(0, 2)) * 2) + 1

  elseif freeze == 1 then
  dir = 0
  elseif stop == 1 then
  dir = 0
  endif

  // move and print scrubber highlighter
  ScrubPos:i = 5 + (gndx * 50)                // derive x-position
  Smsg:S = sprintf("pos(%d, 5)", ScrubPos)    // create message string
  chnset Smsg, "ScrubberID"                   // send new position to widget

  // shift index for next note
  if (dir == 1) then                          // fwd
  gnotecount = gnotecount + 1                 // increment note index
  gndx = wrap:i(gnotecount, 0, ftlen(gnotes)) // wrap out of range values
  gndx = int(gndx)
  elseif (dir == 2) then                      // fwd/bwd
  gnotecount = gnotecount + 1                 // increment note index
  gndx = mirror:i(gnotecount, 0, ftlen(gnotes) - 1) // mirror out of range values
  gndx = int(gndx)
  elseif (dir == 3) then                      // bwd
  gnotecount = gnotecount - 1                 // decrement note index
  gndx = wrap:i(gnotecount, -0.5, ftlen(gnotes) - 0.5) // wrap out of range values
  gndx = int(gndx)
  endif
endin

instr 3
  res:k init 0.7                              // Resonance, 0 to 0.99
  lev:k init 0.5                              // Level, 0 to 1
  echo:k init 0.3                             // Echo, 0 to 1
  rpts:k init 0.4                             // Repeats, 0 to 1
  fshift:k init 0                             // Harmonic, 0 to 32
  porttime:k = linseg:k(0, 0.001, 1)          // portamento time ramps up quickly from zero, holds at '1'
  note:k = portk(gnote, porttime * 0.001)     // portamento smoothing to note number changes
  kcf:k = portk(gkcf, porttime * 0.001)       // portamento smoothing to filter cutoff frequency (prevents clicks resulting from discontinuities)
  amp:k = portk(gamp, porttime)               // portamento smoothing to amplitude (prevents clicks resulting from discontinuities)
  a1:a = vco2(gamp * lev, cpsmidinn(note), 0, 0.5) // VCO audio signal generator
  a1 = moogladder(a1, kcf, res)               // moogladder lowpass filter
  a1 = FreqShifter(a1, cpsmidinn(note) * fshift * 0.5, gsine) // frequency shift applied to audio signal (using a UDO: see above). Frequency is a function of note number of the sequence and the on-screen control 'harm.'
  idry:i = ftgen(0, 0, 1024, 7, 1, 512, 1, 512, 0) // table used to shape amplitude control of the 'dry' signal level
  kdry:k = table:k(echo, idry, 1)             // read 'dry' signal level
  aR:a = a1 * lev * kdry                      // scale audio signal with 'Level' and 'Echo' controls
  aL:a = delay(aR, 0.002)                     // slightly delay audio signal (used to create a stereo effect)
  outs aL * 5.7, aR * 5.7                     // send audio to outputs (left channel slightly delayed)

  // delay effect
  time:k init 3                               // Time, 0 to 7
  itimes:i = ftgen(0, 0, 8, -2, 0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2) // table of delay time multipliers
  mult:k = table:k(time, itimes)              // read delay time multiplier
  ktempo:k = portk(gtempo, porttime)          // long portamento smoothing to changes in tempo
  mult = portk(mult, porttime * 0.001)        // very short portamento smoothing to changes to delay time using the 'Time' widget
  kdeltim:k = (60 / ktempo) * mult            // calculate delay time
  adeltim:a = interp(kdeltim)                 // convert to a-rate with interpolation
  buf:a delayr (60 * 2) / 10                  // create an audio delay buffer
  tapL:a = deltapi(adeltim)                   // tap delay buffer
  delayw (aL * echo) + (tapL * rpts)          // write audio into delay buffer. Add in a bit of feedback
  buf delayr (60 * 2) / 10                    // create an audio delay buffer
  tapR:a = deltapi(adeltim)                   // tap delay buffer
  delayw (aR * echo) + (tapR * rpts)          // write audio into delay buffer. Add in a bit of feedback
  outs tapL * 5.7, tapR * 5.7                 // send audio to outputs (right channel slightly delayed)
endin
</CsInstruments>
<CsScore>
// tables for note numbers, velocities and speeds

i 1 0 40  // instrument to play note sequence
i 3 0 40  // instrument to play note sequence
</CsScore>
</CsoundSynthesizer>
