<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-two-suns-modern.csd: A Planet with Two Suns
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0                                     // random number generators seeded form system clock. ensures a different planet and a different galaxy each time the example is run.
gPlanetSize@global:i = 100                 // basic size for planet
gPanelWidth@global:i = 500                 // width of panel for planet visualisation
gPanelHeight@global:i = 500                // height of panel for planet visualisation
// fltk interface code
// label                        |     width     |    height     | x | y

// create a star background (disable or limit the number of stars on low powered machines)
icount:i = 1                               // counter used in the star creation process
nstars:i = 100                             // number of stars
loop:                                      // loop back to here each time a new star is born
ix:i = random:i(0, gPanelWidth - 2)        // random x position
iy:i = random:i(0, gPanelWidth - 2)        // random y position
// type | font |   size       | width | height |  x  |  y

loop_le icount, 1, nstars, loop            // looping process to create many randomly placed and sized stars from a few lines of code
// create the planet
// type | font | size |     width     |     height       | x  | y
red:i = random:i(0, 255.999)               // random colours for planet...
green:i = random:i(0, 255.999)             // ...
blue:i = random:i(0, 255.999)              // ...

// label      | width | height | x | y
// switches                                            on | off | type | width | height | x  | y | opcode | ins | starttim | idur
greset@global:k init 0                     // Reset Orbit
// value display boxes   width | height | x |  y

// value input boxes   min | max | step   | type | width | height | x  | y

// general_text_settings   size | font |  align | red | green | blue
// button banks      type | numx | numy | width | height | x | y | opcode | ins | starttim | dur
gSonificationMode@global:k init 0
// general_text_settings   size | font |  align | red | green | blue
// text boxes       type | font | size | width | height | x |  y

// sliders         min  |   max | exp | type |  disp        | width | height | x | y
gmass1@global:k init 0.1                   // Mass 1 (k-rate), 0.001 to 10
gmass2@global:k init 0.7                   // Mass 2 (k-rate), 0.001 to 10
gsep@global:k init 0.5                     // Separation (k-rate), 0.001 to 10
gdelta@global:k init 0.2                   // Delta (i-rate), 0 to 1
gkx@global:k init -0.5                     // Init. Coord. X (i-rate), -1 to 1
gky@global:k init 0.3                      // Init. Coord. Y (i-rate), -1 to 1
gkz@global:k init -0.1                     // Init. Coord. Z (i-rate), -1 to 1
gkvx@global:k init -0.69                   // Init. Vector X (i-rate), -1 to 1
gkvy@global:k init 0.5                     // Init. Vector Y (i-rate), -1 to 1
gkvz@global:k init 0.22                    // Init. Vector Z (i-rate), -1 to 1
gfric@global:k init 0                      // Friction (i-rate), 0 to 4
gScalDisp@global:k init 5                  // Scale Display/Data Sonification, 1 to 100
gamp@global:k init 0.1                     // Sonification Amplitude, 0 to 1
gUpdateRate@global:k init 40               // Display Update Rate, 2 to 100

// instructions and info panel

// text boxes            type | font | size | width | height | x | y

gsine@global:i = ftgen(0, 0, 4097, 10, 1)  // a sine wave
instr 1
  trig:k = changed(gdelta, gkvx, gkvy, gkvz, gfric, gkx, gky, gkz, greset) // sense changes in sliders that control i-time input arguments
  if trig == 1 then                        // if a 'changed' trigger has been sensed
  reinit UPDATE_PLANET                     // begin a reinitialisation pass
  endif                                    // end of conditional branch
UPDATE_PLANET:                             // label called 'update_planet'. reinitialisation begins from here
  greset init 0
  delta:i = (i(gdelta)^6) * (1 - 0.00001) + 0.00001 // CREATE idelta VALUE FROM 0 - 1 INPUT VALUE (THIS IS DONE IN THIS WAY DUE TO PROBLEMS WITH EXPONENTIALLY SCALED FLTK VALUATORS WITH VERY LOW MINIMUM VALUES)
  ax:a, ay:a, az:a planet gmass1, gmass2, gsep, i(gkx), i(gky), i(gkz), i(gkvx), i(gkvy), i(gkvz), delta, i(gfric) // ] [, iskip]
  rireturn                                 // return from reinitialisation
  kx:k = downsamp(ax)                      // create k-rate version of output x coord
  ky:k = downsamp(ay)                      // create k-rate version of output y coord
  kz:k = downsamp(az)                      // create k-rate version of output z coord
  // move and resize the fltk 'planet'
  kmetro:k = metro(gUpdateRate)            // metronome that triggers updating of the fltk 'planet'
  kx = (kx + (gScalDisp / 2)) / gScalDisp  // rescale x - coord
  ky = (ky + (gScalDisp / 2)) / gScalDisp  // rescale y - coord
  kz = (kz + (gScalDisp / 2)) / gScalDisp  // rescale z - coord
  if kmetro=1 then                         // if a metronome impulse is received...
  reinit UPDATE                            // begin a reinitialisation pass from label 'update'
  endif                                    // end of conditional branch
UPDATE:                                    // a label. reinitialisation to reset the widget position begins from here.
  PlanetSize:i = i(kz) * gPlanetSize       // PLANET SIZE RESCALED ACCORDING TO DISTANCE (z-plane) VALUE

  textsize:i = limit:i(PlanetSize, 0.0001, 800)

  rireturn                                 // return from reinitialisation pass

  if gSonificationMode == 0 then
  // data-sonification
  delx:k = delayk(kx, 0.2)
  dely:k = delayk(ky, 0.2)
  delz:k = delayk(kz, 0.2)
  chngx:k = abs(kx - delx)
  chngy:k = abs(ky - dely)
  chngz:k = abs(kz - delz)
  kamp:k = limit:k(chngx + chngy + chngz, gamp / 10, gamp)
  porttime:k = linseg:k(0, 0.001, 0.1)
  kamp = portk(kamp, porttime)
  aamp:a = interp(kamp)
  cps:k = cpsoct(((kx - 0.5) * 2) + 8)
  car:k = 1
  mod:k = 1 + (ky * 6)
  ndx:k = (kz^3) * 6
  ifn:i = gsine
  sig:a = foscili(aamp, cps, car, mod, ndx, ifn) // [, iphs] ;
  outall sig * 8.5
  else
  // direct sonification
  sig = clip((ax * ay * az) * gamp, 0, 0dbfs) // clip out of range audio to protect blown speakers and ears
  outall sig * 8.5
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
