<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-grain-basic-modern.csd: grain
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code

// label   | width | height | x | y

// borders    type | font | size | width | height | x | y

// switches                              on | off | type | width | height | x | y | opcode | ins | starttim | idur
gOnOff@global:k init 1                      // On/Off(MIDI)
ggrnd@global:k init 0                       // Pointer random/static
gMIDIToPch@global:k init 0                  // MIDI to Pitch
gMIDIToDens@global:k init 0                 // MIDI to Density

// number display boxes  width | height | x | y

// sliders         min     |  max  | exp | type |   disp   | width | height | x   | y
gamp@global:k init 0.05                     // Amplitude, 0 to 1
gdur@global:k init 0.25
gkratio@global:k init 1
gkcps@global:k init cpsoct(8)
gfmd@global:k init 0                        // Pitch randomization, 0 to .3
gdens@global:k init 20
gDensRnd@global:k init 0                    // Density randomize amount, 0 to 10
gampoff@global:k init 0                     // Amplitude offset, 0 to 1
gAtt@global:k init 0.05                     // Grain cloud envelope: Attack time, 0.05 to 10
gRel@global:k init 0.05                     // Grain cloud envelope: Release, 0.05 to 10
gRvbAmt@global:k init 0.1                   // Reverb: Level, 0 to 1
gRvbSize@global:k init 0.85                 // Reverb: Size, 0 to 1

// counters           min | max | STEP1 | STEP2 | type | width | height | x | y | opcode
gwfn@global:k init 1                        // Grain envelope, 1 to 6
gsfn@global:k init 1                        // Sound file input, 1 to 5

// text boxes                                              type | font | size | width | height | x | y

// initial values of sliders
// opcode  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// record output panel

// buttons                         label       | on | off | type | width | height | x | y | opcode | ins | starttim | dur
gfileopen@global:k init 0                   // File open
grecord@global:k init 0                     // Record

grecL@global:a init 0                       // initialize record signal audio variable left channel (to zero / silence)
grecR@global:a init 0                       // initialize record signal audio variable left channel (to zero / silence)

// end of fltk interface code

// the sound files used in the granulation
// num | init_time | size | gen_routine | file_path          | in_skip | format | channel
gfile1L@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1)
gfile2L@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1)
gfile3L@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1)

gfile1R@global:i = ftgen(0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1) // mono file so use left channel again
gfile2R@global:i = ftgen(0, 0, 524288, 1, "loop.wav", 0, 4, 1) // mono file so use left channel again
gfile3R@global:i = ftgen(0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2) // stereo file so use right channel

gsine@global:i = ftgen(0, 0, 4096, 10, 1)   // sine wave
gibuzz@global:i = ftgen(0, 0, 2048, 11, 30, 1, 0.8) // buzz waveform

giratio@global:i = ftgen(0, 0, 4096, -16, 0.125, 1024, 4, 4)
gicps@global:i = ftgen(0, 0, 4096, -16, 50, 1024, 4, 2000)

// grain envelope window function tables:
gwfn1@global:i = ftgen(0, 0, 512, 20, 2)    // hanning window
gwfn2@global:i = ftgen(0, 0, 512, 7, 0, 12, 1, 500, 0) // percussive - straight segments
gwfn3@global:i = ftgen(0, 0, 512, 5, 0.001, 12, 1, 500, 0.001) // percussive - exponential segments
gwfn4@global:i = ftgen(0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0) // gate - with anti-click ramp up and ramp down segments
gwfn5@global:i = ftgen(0, 0, 512, 7, 0, 500, 1, 12, 0) // reverse percussive - straight segments
gwfn6@global:i = ftgen(0, 0, 512, 5, 0.001, 500, 1, 12, 0.001) // reverse percussive - exponential segments

gRvbSendL@global:a init 0
gRvbSendR@global:a init 0

instr 1
  porttime:k = linseg:k(0, 0.001, 0.1)      // create a variable function that rapidly ramps up to a set value

  MIDIActiveValue:i = 1                     // if MIDI activated
  MIDIflag:i = (p4 > 0 ? 1 : 0)             // if fltk activated

  icps:i = (p4 > 0 ? cpsmidinn(p4) : 220)   // read MIDI pitch values - this value can be mapped to grain density and/or pitch depending on the setting of the MIDI mapping switches

  if gOnOff=0 && MIDIflag=0 then            // sense fltk on/off switch & check this isn't a MIDI note
  turnoff                                   // turnoff this instrument immediately
  endif                                     // end of this conditional branch

  if MIDIflag=1 && gMIDIToPch=1 then        // if this is a MIDI activated note and MIDI-to-pitch switch is on...
  ratio:k = icps / cpsoct(8)                // map to MIDI note value to ratio value (convert to ratio: middle c is point of unison)
  kcps:k = icps                             // map MIDI note value to CPS value
  else                                      // otherwise...
  ratio = portk(gkratio, porttime)          // ratio value taken from fltk slider
  kcps = portk(gkcps, porttime)             // CPS value taken from fltk slider
  endif                                     // end of this conditional branch

  if MIDIflag=1 && gMIDIToDens=1 then       // if this is a MIDI activated note and MIDI-to-density switch is on...
  dens:k = icps                             // map to MIDI note value to grain density
  else                                      // otherwise...
  dens = portk(gdens, porttime)             // portamento is applied to smooth value changes via the fltk sliders
  endif                                     // end of this conditional branch

  kSwitch:k = changed(gwfn, gsfn, ggrnd)
  if kSwitch=1 then                         // if i-rate variable change trigger is '1'...
  reinit START                              // begin a reinitialisation pass from label 'start'
  endif
START:

  sfnL:i = gfile1L + i(gsfn) - 1            // source sound/waveform function table
  sfnR:i = gfile1R + i(gsfn) - 1            // source sound/waveform function table
  if i(gsfn)=4 then
  sfnL = gsine
  sfnR = sfnL
  elseif i(gsfn)=5 then
  sfnL = gibuzz
  sfnR = sfnL
  endif
  wfn:i = gwfn1 + i(gwfn) - 1

  DensRnd:k = exprand:k(gDensRnd)           // create a random offset factor that will be applied to for density
  dens = dens * (1 + DensRnd)               // density value is offset by random factor
  mgdur:i = 1                               // maximum grain duration

  if gsfn <= 3 then                         // if input table for grains is a sound file...
  kpitch:k = (sr * ratio) / ftlen(sfnL)
  else                                      // otherwise (waveform)...
  kpitch = kcps
  endif

  // the amplitude offset parameter is modified to what i think is a slightly more useful arrangement
  SigL:a = grain(gamp, kpitch, dens, -(gampoff * gamp), gfmd, gdur, sfnL, wfn, mgdur, i(ggrnd))
  SigR:a = grain(gamp, kpitch, dens, -(gampoff * gamp), gfmd, gdur, sfnR, wfn, mgdur, i(ggrnd))

  rireturn                                  // return to performance time passes
  env:a = expsegr:a(0.0001, i(gAtt), 1, i(gRel), 0.0001) // cloud amplitude envelope
  SigL = SigL * env                         // scale audio signal with fltk amplitude slider and grain cloud envelope
  SigR = SigR * env                         // scale audio signal with fltk amplitude slider and grain cloud envelope
  grecL = grecL + SigL                      // add granular synthesis signal to global audio record signal variable
  grecR = grecR + SigR                      // add granular synthesis signal to global audio record signal variable
  gRvbSendL = gRvbSendL + (SigL * gRvbAmt)  // add to reverb send variable (left channel)
  gRvbSendR = gRvbSendR + (SigR * gRvbAmt)  // add to reverb send variable (right channel)
  outs SigL * 12, SigR * 12                 // send audio to outputs
endin

instr 2                                     // reverb
  RvbL:a, RvbR:a reverbsc gRvbSendL, gRvbSendR, gRvbSize, 10000
  outs RvbL * 12, RvbR * 12
  clear gRvbSendL, gRvbSendR
endin

instr 3                                     // update fltk sliders from MIDI controller values
  // MIDI controller synchronisation

  // name    num  min  max
  dur:k = ctrl7:k(1, 1, 0, 1)
  trigdur:k = changed(dur)
  dur = scale(dur, 1, 0.001)
  ratio:k = ctrl7:k(1, 2, 0, 1)
  trigratio:k = changed(ratio)
  ratio = scale(ratio, 4, 0.125)
  cps:k = ctrl7:k(1, 3, 0, 1)
  trigcps:k = changed(cps)
  cps = scale(cps, 5000, 1)
  dens:k = ctrl7:k(1, 4, 0, 1)
  trigdens:k = changed(dens)
  dens = scale(dens, 500, 1)
endin

instr 99                                    // recording instrument
  if grecord=1 then                         // IF 'Record' SWITCH IS ON...
  // OPCODE FILENAME         | FORMAT | OUT1  | OUT2 etc...
  endif                                     // end of this conditional branch
  clear grecL, grecR                        // clear global audio record variables
endin
</CsInstruments>
<CsScore>
i 2 0 36  // REVERB
i 3 0 36  // SYNC MIDI AND FLTK
// a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
