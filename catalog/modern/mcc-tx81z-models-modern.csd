<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-tx81z-models-modern.csd: The Yamaha TX81Z Models
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                  | width | height | x | y

// value display boxes   label  | width | height | x | y

// sliders                    min   |  max  | exp | type |    disp    | width | height | x  |  y
gamp@global:k init 0.5                   // Amplitude (CC#7), 0 to 1
gkc1@global:k init 1                     // Control 1 (CC#3), 0 to 99
gkc2@global:k init 1                     // Control 2 (CC#4), 0 to 99
gvdepth@global:k init 0.2                // Vibrato Depth (CC#1), 0.0001 to 1
gvrate@global:k init 0                   // Vibrato Rate (CC#2), 0 to 10
// general_text_settings   size | font |  align | red | green | blue

// button banks     type | numx | numy | width | height | x | y | opcode
gpreset@global:k init 0
// general_text_settings   size | font |  align | red | green | blue

// text boxes       type | font | size | width | height | x |  y

// set initial values of fltk valuators  value | handle

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

// end of fltk interface code
gsine@global:i = ftgen(0, 0, 1024, 10, 1)
gtwopeaks@global:i = ftgen(0, 0, 1024, 1, "twopeaks.aiff", 0, 0, 0)
gfwavblnk@global:i = ftgen(0, 0, 1024, 1, "fwavblnk.aiff", 0, 0, 0)
instr 1                                  // TX81Z instrument
  oct:i = octmidinn(p4)
  // pitch bend information is read
  SemitoneBendRange:i = 2                // pitch bend range in semitones (will be defined further later) - suggestion - this could be controlled by an fltk counter
  imin:i = 0                             // equilibrium position
  imax:i = SemitoneBendRange * 0.0833333 // MAX PITCH DISPLACEMENT (IN oct FORMAT)
  bend:k init 0                          // PITCH BEND VARIABLE (IN oct FORMAT)
  freq:k = cpsoct(oct + bend)
  iporttime:i = 0.1                      // portamento time
  kporttime:k = linseg:k(0, 0.001, iporttime, 1, iporttime) // portamento time rises up quickly to desired value
  kc1:k = portk(gkc1, kporttime)         // portamento is applied to control variables
  kc2:k = portk(gkc2, kporttime)         // portamento is applied to control variables
  kvel:i = 0 + p5 * (1 - (0)) / 127      // key velocity is read
  amp:k = portk(gamp * kvel, kporttime)  // amplitude is derived from on-screen amplitude control and key velocity / portamento is applied
  // select the approriate FM opcode according to the setting of the 'type' tick box selecter
  if gpreset == 0 then
  // hammond B3 organ
  // output opcode amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res:a = fmb3(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gsine, gsine)
  elseif gpreset == 1 then
  // tubular bell
  // output opcode amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res = fmbell(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gsine, gsine)
  elseif gpreset == 2 then
  // heavy metal
  // output opcode amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res = fmmetal(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gtwopeaks, gtwopeaks, gsine, gsine)
  elseif gpreset == 3 then
  // percussive flute
  // output opcode  amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res = fmpercfl(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gsine, gsine)
  elseif gpreset == 4 then
  // rhodes electric piano
  // output opcode  amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res = fmrhode(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gfwavblnk, gsine)
  elseif gpreset == 5 then
  // voice
  // output opcode amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4 | vibrato_f.table
  res = fmvoice(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gsine, gsine)
  elseif gpreset == 6 then
  // wurlitzer electric piano
  // output opcode  amplitude | frequency | CONTROL_1 | CONTROL_2 | vibrato_depth | vibrato_rate | f.TABLE_1 | f.TABLE_2 | f.TABLE_3 | f.TABLE_4  | vibrato_f.table
  res = fmwurlie(amp, freq, kc1, kc2, gvdepth, gvrate, gsine, gsine, gsine, gfwavblnk, gsine)
  endif
  env:a = linsegr:a(0, 0.0001, 1, 3600, 1, 0.1, 0) // a simple MIDI responsive envelope to prevent clicks at the start and end of notes
  outs (res * env) * 3.3, (res * env) * 3.3 // send audio to outputs - multiply by amplitude envelope
endin

instr 2                                  // scan MIDI controllers and update fltk on-screen slider. this implements dual fltk and MIDI capability
  // output   opcode  channel | cc.number |  min  | max
  vdepth:k init 0.0001                   // controller 1, 0.0001 to 1
  vrate:k init 5                         // controller 2, 0 to 10
  kc1:k init 49.5                        // controller 3, 0 to 99
  kc2:k init 49.5                        // controller 4, 0 to 99
  amp:k init 0.8                         // controller 7, 0 to 1
  trig1:k = changed(vdepth)              // if the variable changes from its previous value
  trig2:k = changed(vrate)               // if the variable changes from its previous value
  trig3:k = changed(kc1)                 // if the variable changes from its previous value
  trig4:k = changed(kc2)                 // if the variable changes from its previous value
  trig7:k = changed(amp)                 // if the variable changes from its previous value
  // I.E. IF THE MIDI SLIDER IS MOVED THEN THE VARIABLE ktrig WILL ASSUME THE VALUE '1', OTHERWISE IT WILL BE ZERO.
  // opcode      |   trigger |  value  | handle

endin
</CsInstruments>
<CsScore>
i 2 0 14  // i2 IMPLEMENTS DUAL FLTK AND MIDI CAPABILITIES AND ALSO KEEPS PERFORMANCE GOING FOR 1 HOUR
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
