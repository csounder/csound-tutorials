<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-ball-in-a-box-modern.csd: Ball in a Box
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Author: Iain McCurdy (2015)

instr 1                       // read widgets
  gkrx@global:k init 5        // Rx, 0.1 to 20
  gkry@global:k init 6        // Ry, 0.1 to 20
  gkrz@global:k init 4        // Rz, 0.1 to 20
  gsrcx@global:k init 0.131   // Source: X, 0 to 1
  gsrcy@global:k init 0.243   // Source: Y, 0 to 1
  gsrcz@global:k init 0.717   // Source: Z, 0 to 1
  gdiff@global:k init 1       // Diffusion, 0.01 to 1
  gdecay@global:k init 0.3    // Decay, 0.01 to 1
  grdistance@global:k init 0.3 // Distance, 0.001 to 9
  ghydecay@global:k init 0.1  // High frequency decay, 0.001 to 1
  gdirect@global:k init 0.5   // Direct, 0 to 1
  gearly_diff@global:k init 0.8 // Early diffusion, 0 to 1
  grcvx@global:k init 7.331   // Receiver: X, -10 to 10
  grcvy@global:k init -3.973  // Receiver: Y, -10 to 10
  grcvz@global:k init 6.791   // Receiver: Z, -10 to 10
  gmix@global:k init 0.5      // Mix, 0 to 1
  glevel@global:k init 0.5    // Level, 0 to 1
endin

instr 2                       // reverb
  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  kSwitch:k = changed(gkrx, gkry, gkrz, gsrcx, gsrcy, gsrcz, gdiff, gdecay, grdistance, ghydecay, gdirect, gearly_diff, grcvx, grcvy, grcvz) // GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
  if kSwitch=1 then           // IF kSwitch=1 THEN
  reinit UPDATE               // begin a reinitialization pass from label 'update'
  endif                       // end of conditional branching
UPDATE:                       // a label
  irx:i = i(gkrx)             // create i-rate variables from k-rate variables
  iry:i = i(gkry)             // create i-rate variables from k-rate variables
  irz:i = i(gkrz)             // create i-rate variables from k-rate variables
  srcx:k init i(gsrcx) * irx  // the actual location of the source sound is defined relative to the size of the room
  srcy:k init i(gsrcy) * iry  // the actual location of the source sound is defined relative to the size of the room
  srcz:k init i(gsrcz) * irz  // the actual location of the source sound is defined relative to the size of the room
  idiff:i = i(gdiff)          // create i-rate variables from k-rate variables
  gBaboVals@global:i = ftgen(1, 0, 8, -2, i(gdecay), i(ghydecay), i(grcvx), i(grcvy), i(grcvz), i(grdistance), i(gdirect), i(gearly_diff))
  RvbL:a, RvbR:a babo aL + aR, srcx, srcy, srcz, irx, iry, irz, idiff, gBaboVals // babo reverberator
  rireturn                    // return to performance time passes
  outs (((RvbL * gmix) + (aL * (1 - gmix))) * glevel) * 3.4, (((RvbR * gmix) + (aR * (1 - gmix))) * glevel) * 3.4
endin
</CsInstruments>
<CsScore>
i 1 0   36
i 2 0.1 36  // REVERB INSTRUMENT PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
