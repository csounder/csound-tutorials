<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-babo-moving-modern.csd: Walking through the Box
// Nicola Bernardini. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 0.95, 0.95, 0, 0, 0, 0.3, 0.5, 0.8)  // brighter
Tab2@global:i = ftgen(2, 0, 8, -2, 0.95, 0.5, 0, 0, 0, 0.3, 0.5, 0.8)  // default (to be set as)
Tab3@global:i = ftgen(3, 0, 8, -2, 0.95, 0.01, 0, 0, 0, 0.3, 0.5, 0.8)  // darker
Tab4@global:i = ftgen(4, 0, 8, -2, 0.95, 0.7, 0, 0, 0, 0.3, 0.1, 0.4)  // to hear the effect of diffusion
Tab5@global:i = ftgen(5, 0, 8, -2, 0.9, 0.5, 0, 0, 0, 0.3, 2.0, 0.98)  // to hear the movement
Tab6@global:i = ftgen(6, 0, 8, -2, 0.99, 0.1, 0, 0, 0, 0.3, 0.5, 0.8)  // default vals

// babo_expert.orc
// Written by Nicola Bernardini
// Initialize the global variables.

// full blown babo instrument with movement
instr 2
  xstart:i = p4  // start x position of source (left-right)
  xend:i = p7    // end x position of source
  ystart:i = p5  // start y position of source (front-back)
  yend:i = p8    // end y position of source
  zstart:i = p6  // start z position of source (up-down)
  zend:i = p9    // end z position of source
  xsize:i = p10  // width of the resonator
  ysize:i = p11  // depth of the resonator
  zsize:i = p12  // height of the resonator
  idiff:i = p13  // diffusion coefficient
  expert:i = p14 // power user values stored in this function

  input:a = soundin("dl_break1.aif")
  source_x:k = line:k(xstart, p3, xend)
  source_y:k = line:k(ystart, p3, yend)
  source_z:k = line:k(zstart, p3, zend)

  al:a, ar:a babo input * 0.7, source_x, source_y, source_z, xsize, ysize, zsize, idiff, expert

  outs al * 0.24, ar * 0.24
endin

// babo_expert.orc
</CsInstruments>
<CsScore>
// babo_expert.sco
// Written by Nicola Bernardini
// full blown instrument
// p4 : start x position of source (left-right)
// p5         : end   x position of source
// p6 : start y position of source (front-back)
// p7         : end   y position of source
// p8 : start z position of source (up-down)
// p9         : end   z position of source
// p10        : width  of the resonator
// p11        : depth  of the resonator
// p12 : height of the resonator
// p13 : diffusion coefficient
// p14 : power user values stored in this function

//          decay  hidecay rx ry rz rdistance direct early_diff
// gen. number: negative to avoid rescaling

i 2 0 10 6  4  3  6   4   3  14.39 11.86 10  1   6  // defaults
i 2 + 4  6  4  3  6   4   3  14.39 11.86 10  1   1  // hear brightness 1
i 2 + 4  6  4  3  -6  -4  3  14.39 11.86 10  1   2  // hear brightness 2
i 2 + 4  6  4  3  -6  -4  3  14.39 11.86 10  1   3  // hear brightness 3
i 2 + 3  .6 .4 .3 -.6 -.4 .3 1.439 1.186 1.0 0.0 4  // hear diffusion 1
i 2 + 3  .6 .4 .3 -.6 -.4 .3 1.439 1.186 1.0 1.0 4  // hear diffusion 2
i 2 + 4  12 4  3  -12 -4  -3 24.39 21.86 20  1   5  // hear movement
i 2 + 4  6  4  3  6   4   3  14.39 11.86 10  1   1  // hear brightness 1
i 2 + 4  6  4  3  -6  -4  3  14.39 11.86 10  1   2  // hear brightness 2
i 2 + 4  6  4  3  -6  -4  3  14.39 11.86 10  1   3  // hear brightness 3
i 2 + 3  .6 .4 .3 -.6 -.4 .3 1.439 1.186 1.0 0.0 4  // hear diffusion 1
// ||||||||||||||||||| ||||||||||||||||| | --: expert values function
// ||||||||||||||||||| ||||||||||||||||| +--: diffusion
// ||||||||||||||||||| : optimal room dims according to Milner and Bernard JASA 85(2), 1989
// : source position start and end
e
// babo_expert.sco
</CsScore>
</CsoundSynthesizer>
