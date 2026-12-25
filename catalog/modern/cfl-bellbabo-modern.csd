<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bellbabo-modern.csd: Bell BABO
// Brandon Bell. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// BellBABO
// Adapted by
// Brandon Bell
// 6/10/12

gkX@global:k init 6      // k X
gkY@global:k init 4      // k Y
gkZ@global:k init 3      // k Z
gwet@global:k init 0.4   // k Wet
gXsize@global:k init 14  // k Xsize
gYsize@global:k init 11  // k Ysize
gZsize@global:k init 10  // k Zsize
gtype@global:k init 0    // type
seed 0

instr 1999               // the end
  event_i "e", 0, 30
endin

instr 10

  trig:k = metro(100)
  if (trig == 1) then

  endif

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif

endin

instr 1

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  kx:k = port(gkX, 0.01)
  ky:k = port(gkY, 0.01)
  kz:k = port(gkZ, 0.01)
  xsize:k = port(gXsize, 0.01)
  ysize:k = port(gYsize, 0.01)
  zsize:k = port(gZsize, 0.01)

  wet:k = port(gwet, 0.01)

  // ktype port gktype, .01

  denorm inL, inR

  ins:a = inL + inR
  // ains    =    ains + 0.000001 * 0.000001

  // aoutL,aoutR  babo    ains*0.4, kx, ky, kz, i(kxsize), i(kysize), i(kzsize)
  // aoutL,aoutR  babo    ains*0.4, kx, ky, kz, i(kxsize) + 14.39, i(kysize) + 11.86, i(kzsize) + 10

  if (gtype == 0) then
  outL:a, outR:a babo ins * 0.4, kx, ky, kz, i(xsize) + 3.5, i(ysize) + 3, i(zsize) + 2.5

  elseif (gtype == 1) then
  outL, outR babo ins * 0.4, kx, ky, kz, i(xsize) + 7, i(ysize) + 6, i(zsize) + 5

  elseif (gtype == 2) then
  outL, outR babo ins * 0.4, kx, ky, kz, i(xsize) + 10, i(ysize) + 9, i(zsize) + 7.5

  elseif (gtype == 3) then
  outL, outR babo ins * 0.4, kx, ky, kz, i(xsize) + 14, i(ysize) + 12, i(zsize) + 10

  // aoutL,aoutR  babo    ains*0.4, kx, ky, kz, ixsize + 14.39, iysize + 11.86, izsize + 10
  // aoutL,aoutR  babo    ains*0.4, kx, ky, kz, ixsize + 5, iysize + 5, izsize + 5
  // aoutL,aoutR  babo    ains*0.4, kx, ky, kz, 14.39, 11.86, 10

  endif

  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outL2:a = ntrpol:a(inL, outL, wet)
  outR2:a = ntrpol:a(inR, outR, wet)
  outs outL2, outR2

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 10   0 40
</CsScore>
</CsoundSynthesizer>
