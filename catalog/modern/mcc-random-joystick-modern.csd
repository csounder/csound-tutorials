<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-random-joystick-modern.csd: A Joystick Moved by Chance
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// fltk interface code
// label                                       | width | height | x | y

// value_display_boxes     width | height | x | y

// xy panels    minx | maxx | miny | maxy | expx | expy | dispx | dispy | width | height | x | y
gkx@global:k init 0
gky@global:k init 0
// slider                 min | max | exp | type | disp | width | height |  x  | y
gMinX@global:k init 0                      // , 0 to 1
gMaxX@global:k init 1                      // , 0 to 1
gMinY@global:k init 0                      // , 0 to 1
gMaxY@global:k init 1                      // , 0 to 1
gXFreq@global:k init 1                     // X:Frequency, .001 to 10
gYFreq@global:k init 1                     // Y:Frequency, .001 to 10
gXi_h@global:k init 1                      // X:Interpolating <-> Sample and Hold, 0 to 1
gYi_h@global:k init 1                      // Y:Interpolating <-> Sample and Hold, 0 to 1
ggain@global:k init 0.03                   // Gain, 0 to 0.2
// set_initial_values  value | handle

// instructions and info panel
// text boxes            type | font | size | width | height | x | y

gsine@global:i = ftgen(0, 0, 1024, 10, 1)  // sine wave
gexp@global:i = ftgen(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5) // exponential curve
instr 1
  kxh:k = randomh:k(gMinX, gMaxX, gXFreq)  // generate sample and hold type random values
  kyh:k = randomh:k(gMinY, gMaxY, gYFreq)  // generate sample and hold type random values
  kxi:k = lineto(kxh, 1 / gXFreq)          // interpolate values
  kyi:k = lineto(kyh, 1 / gYFreq)          // interpolate values
  kx:k = ntrpol:k(kxi, kxh, gXi_h)         // crossfade between interpolating and sample and hold type random values
  ky:k = ntrpol:k(kyi, kyh, gYi_h)         // crossfade between interpolating and sample and hold type random values
  kmetro:k = metro(20)                     // this metronome is used to limit the maximum rate of widget update
  if kmetro == 1 then
  trigx:k = changed(kx)                    // CREATE A TRIGGER (MOMENTARY 1 VALUE) EACH TIME kx CHANGES
  trigy:k = changed(ky)                    // CREATE A TRIGGER (MOMENTARY 1 VALUE) EACH TIME ky CHANGES

  endif
  // sound is produced by the FOF opcode:
  // asig  FOF  gkamp  |      kfund          |      kform        | gkoct | gkband | gkris | gkdur | gkdec | iolaps | ifna |  ifnb |  itotdur
  sig:a = fof(ggain, cpsoct(((1 - ky) * 4) + 4), cpsoct((kx * 6) + 6), 0, 50, 0.003, 0.1, 0.007, 500, gsine, gexp, 3600)
  outs sig * 13, sig * 13
endin
</CsInstruments>
<CsScore>
i 1 0 36  // INSTRUMENT 1 PLAYS FOR 1 HOUR
</CsScore>
</CsoundSynthesizer>
