<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bellspat3d-modern.csd: Bell 3D Spat
// Brandon Bell. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Bell3dSpat
// Adapted by
// Brandon Bell
// 2/29/12

// Thanks to Istvan Varga for the spat3d example text in the Csound Manual
gkX@global:k init 180                          // k X
gkY@global:k init 1                            // k Y
gkZ@global:k init 1                            // k Z
gwet@global:k init 1                           // k Wet
seed 0

dep:i = 3                                      // early reflection depth
tmp:i = ftgen(1, 0, 64, -2, dep, 48, -1, 0.01, 0.25, 123, 1, 21.982, 0.05, 0.87, 4000, 0.6, 0.7, 2, 1, 1.753, 0.05, 0.87, 3500, 0.5, 0.7, 2, 1, 15.22, 0.05, 0.87, 5000, 0.8, 0.7, 2, 1, 9.317, 0.05, 0.87, 5000, 0.8, 0.7, 2, 1, 17.545, 0.05, 0.87, 5000, 0.8, 0.7, 2, 1, 12.156, 0.05, 0.87, 5000, 0.8, 0.7, 2)
instr 1999                                     // the end
  event_i "e", 0, 30
endin

instr 10

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif

endin

instr 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1)        // the live input
  inR:a = inL

  kXv:k = tonek(gkX, 360)
  kYv:k = tonek(gkY, 180)
  kZv:k = tonek(gkZ, 180)

  wet:k = port(gwet, 0.01)

  kXa:k = kXv
  kYa:k = kYv
  kZa:k = kZv

  denorm inL, inR

  ins:a = inL + inR

  // kazim     line   0, 10, 360            ; move sound source around
  // kdist     line   1, 10, 4               ; distance

  kX:k = sin(kXa * 3.14159 * 0.0055556) * kYa  // convert polar coordinates
  kY:k = cos(kXa * 3.14159 * 0.0055556) * kYa
  kZ:k = kZa

  ins = ins + 0.000001 * 0.000001              // avoid underflows

  imode:i = 1                                  // change this to 3 for 8 spk in a cube,
  // or 1 for simple stereo

  aW:a, aX:a, aY:a, aZ:a spat3d ins * 0.7, kX, kY, kZ, 1.0, 1, imode, 2, 2 // spat3d opcode

  aW = aW * 1.4142

  // stereo
  outL:a = aW + aY                             // left
  outR:a = aW - aY                             // right

  // quad (square)
  // aFL     =  aW + aX + aY                ; front left
  // aFR     =  aW + aX - aY                ; front right
  // aRL     =  aW - aX + aY                ; rear left
  // aRR     =  aW - aX - aY                ; rear right

  // eight channels (cube)
  // aUFL   =  aW + aX + aY + aZ           ; upper front left
  // aUFR   =  aW + aX - aY + aZ           ; upper front right
  // aURL   =  aW - aX + aY + aZ           ; upper rear left
  // aURR   =  aW - aX - aY + aZ           ; upper rear right
  // aLFL   =  aW + aX + aY - aZ           ; lower front left
  // aLFR   =  aW + aX - aY - aZ           ; lower front right
  // aLRL   =  aW - aX + aY - aZ           ; lower rear left
  // aLRR   =  aW - aX - aY - aZ           ; lower rear right

  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outL2:a = ntrpol:a(inL, outL, wet)
  outR2:a = ntrpol:a(inR, outR, wet)
  outs outL2 * 0.62, outR2 * 0.62

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
