<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-flies-modern.csd: Ten Flies in a Room
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gPanelWidth@global:i = 1000
gPanelHeight@global:i = 530
gsine@global:i = ftgen(0, 0, 131072, 10, 1)
gMaxFlies@global:i = 50

// UDO that provide different portamento times whether a value is rising or falling
opcode SwitchPort(kin:k, UpPort:k, DnPort:k):k
  old:k init 0
  porttime:k = (kin < old ? DnPort : UpPort)
  kout:k = portk(kin, porttime)
  old = kout
  xout kout
endop

// UDO for an i-rate version of the 'scale' opcode
opcode scale_i(val:i, imax:i, imin:i):i
  val = (val * (imax - imin)) + imin
  xout val
endop
instr 1999                                   // the end
  event_i "e", 0, 30
endin

instr 1
  MOUSE_X:k = chnget:k("MOUSE_X")            // track mouse activity
  MOUSE_Y:k = chnget:k("MOUSE_Y")
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT")
  MOUSE_DOWN_RIGHT:k = chnget:k("MOUSE_DOWN_RIGHT")

  Splat:k init 0                             // splat status: 0 = alive, 1 = splatted

  MixL:a, MixR:a init 0                      // audio mix of all buzzing sounds (initialised)
  Liveliness:k init 4                        // Liveliness, 0.1 to 10
  Excursion:k init 50                        // Excursion, 2 to 300
  FlySize:k init 5                           // Fly size, 2 to 12
  oct:k = scale((FlySize - 1) / 9, 7, 12)    // scale buzzing pitch (oct format)
  porttime:k = linseg:k(0, 0.001, 0.05)      // portamento time rises from zero to a held value
  oct = portk(oct, porttime)                 // smooth chages to buzzing frequency
  SwarmSpeed:k init 0.3                      // Swarm speed, 0.1 to 10

  if Splat == 0 then                         // if flies are alive...
  gPopulation@global:k init 10               // Population, 1 to 50
  endif

  if changed(gPopulation) == 1 then          // if a change to the number of flies is made by the user. (Changes made while flies are dead will only register once the flies are unsplatted.)
  event "i", 10, 0, 0                        // call instrument that hides all active flies. This is done so to ensure that deactivated flies are no longer visible. Flies that should be active flies will be made visible immediately after in this instrument.
  endif

  if trigger(Splat, 0.5, 0) == 1 then        // if a succesful splatting has been made...
  event "i", 20, 0, 0                        // call the instrument that splats all active flies
  endif

  if Splat == 0 then                         // if flies are living...
  OffX:k = rspline:k(0, gPanelWidth, SwarmSpeed, SwarmSpeed * 2) // generate variables that move the entire swarm. i.e. the swarm should not move while all flies are splatted.
  OffY:k = rspline:k(0, gPanelHeight, SwarmSpeed, SwarmSpeed * 2)
  endif

  // if a left click is made within the boundaries of the swarm it will be alternately splatted or unsplatted as appropriate
  if trigger(MOUSE_DOWN_LEFT, 0.5, 0) == 1 && MOUSE_X >= (OffX - Excursion) && MOUSE_X <= (OffX + Excursion) && MOUSE_Y >= (OffY - Excursion) && MOUSE_Y <= (OffY + Excursion) then
  Splat = (Splat == 1 ? 0 : 1)
  endif

  // macro for moving and printing an individual fly and creating its buzzing sound

  // expand macro for each fly needed
  iN:i = 1
  if gPopulation < 1 goto SKIP

  if Splat == 0 then
  kX:k = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY:k = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist:k = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp:k = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig:a = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan:k = ((kX * 0.5) / Excursion) + 0.5
  aL:a, aR:a pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize1:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig:k = metro(ksmps, 1 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess:S = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize1, Dist * FlySize1)
  Sident:S = sprintfk("fly_ident%d", 1)
  chnset Smess, Sident
  endif
  iN = 2
  if gPopulation < 2 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize2:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 2 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize2, Dist * FlySize2)
  Sident = sprintfk("fly_ident%d", 2)
  chnset Smess, Sident
  endif
  iN = 3
  if gPopulation < 3 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize3:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 3 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize3, Dist * FlySize3)
  Sident = sprintfk("fly_ident%d", 3)
  chnset Smess, Sident
  endif
  iN = 4
  if gPopulation < 4 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize4:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 4 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize4, Dist * FlySize4)
  Sident = sprintfk("fly_ident%d", 4)
  chnset Smess, Sident
  endif
  iN = 5
  if gPopulation < 5 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize5:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 5 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize5, Dist * FlySize5)
  Sident = sprintfk("fly_ident%d", 5)
  chnset Smess, Sident
  endif
  iN = 6
  if gPopulation < 6 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize6:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 6 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize6, Dist * FlySize6)
  Sident = sprintfk("fly_ident%d", 6)
  chnset Smess, Sident
  endif
  iN = 7
  if gPopulation < 7 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize7:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 7 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize7, Dist * FlySize7)
  Sident = sprintfk("fly_ident%d", 7)
  chnset Smess, Sident
  endif
  iN = 8
  if gPopulation < 8 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize8:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 8 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize8, Dist * FlySize8)
  Sident = sprintfk("fly_ident%d", 8)
  chnset Smess, Sident
  endif
  iN = 9
  if gPopulation < 9 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize9:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 9 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize9, Dist * FlySize9)
  Sident = sprintfk("fly_ident%d", 9)
  chnset Smess, Sident
  endif
  iN = 10
  if gPopulation < 10 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize10:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 10 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize10, Dist * FlySize10)
  Sident = sprintfk("fly_ident%d", 10)
  chnset Smess, Sident
  endif
  iN = 11
  if gPopulation < 11 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize11:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 11 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize11, Dist * FlySize11)
  Sident = sprintfk("fly_ident%d", 11)
  chnset Smess, Sident
  endif
  iN = 12
  if gPopulation < 12 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize12:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 12 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize12, Dist * FlySize12)
  Sident = sprintfk("fly_ident%d", 12)
  chnset Smess, Sident
  endif
  iN = 13
  if gPopulation < 13 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize13:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 13 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize13, Dist * FlySize13)
  Sident = sprintfk("fly_ident%d", 13)
  chnset Smess, Sident
  endif
  iN = 14
  if gPopulation < 14 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize14:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 14 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize14, Dist * FlySize14)
  Sident = sprintfk("fly_ident%d", 14)
  chnset Smess, Sident
  endif
  iN = 15
  if gPopulation < 15 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize15:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 15 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize15, Dist * FlySize15)
  Sident = sprintfk("fly_ident%d", 15)
  chnset Smess, Sident
  endif
  iN = 16
  if gPopulation < 16 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize16:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 16 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize16, Dist * FlySize16)
  Sident = sprintfk("fly_ident%d", 16)
  chnset Smess, Sident
  endif
  iN = 17
  if gPopulation < 17 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize17:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 17 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize17, Dist * FlySize17)
  Sident = sprintfk("fly_ident%d", 17)
  chnset Smess, Sident
  endif
  iN = 18
  if gPopulation < 18 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize18:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 18 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize18, Dist * FlySize18)
  Sident = sprintfk("fly_ident%d", 18)
  chnset Smess, Sident
  endif
  iN = 19
  if gPopulation < 19 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize19:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 19 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize19, Dist * FlySize19)
  Sident = sprintfk("fly_ident%d", 19)
  chnset Smess, Sident
  endif
  iN = 20
  if gPopulation < 20 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize20:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 20 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize20, Dist * FlySize20)
  Sident = sprintfk("fly_ident%d", 20)
  chnset Smess, Sident
  endif
  iN = 21
  if gPopulation < 21 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize21:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 21 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize21, Dist * FlySize21)
  Sident = sprintfk("fly_ident%d", 21)
  chnset Smess, Sident
  endif
  iN = 22
  if gPopulation < 22 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize22:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 22 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize22, Dist * FlySize22)
  Sident = sprintfk("fly_ident%d", 22)
  chnset Smess, Sident
  endif
  iN = 23
  if gPopulation < 23 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize23:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 23 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize23, Dist * FlySize23)
  Sident = sprintfk("fly_ident%d", 23)
  chnset Smess, Sident
  endif
  iN = 24
  if gPopulation < 24 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize24:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 24 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize24, Dist * FlySize24)
  Sident = sprintfk("fly_ident%d", 24)
  chnset Smess, Sident
  endif
  iN = 25
  if gPopulation < 25 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize25:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 25 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize25, Dist * FlySize25)
  Sident = sprintfk("fly_ident%d", 25)
  chnset Smess, Sident
  endif
  iN = 26
  if gPopulation < 26 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize26:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 26 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize26, Dist * FlySize26)
  Sident = sprintfk("fly_ident%d", 26)
  chnset Smess, Sident
  endif
  iN = 27
  if gPopulation < 27 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize27:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 27 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize27, Dist * FlySize27)
  Sident = sprintfk("fly_ident%d", 27)
  chnset Smess, Sident
  endif
  iN = 28
  if gPopulation < 28 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize28:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 28 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize28, Dist * FlySize28)
  Sident = sprintfk("fly_ident%d", 28)
  chnset Smess, Sident
  endif
  iN = 29
  if gPopulation < 29 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize29:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 29 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize29, Dist * FlySize29)
  Sident = sprintfk("fly_ident%d", 29)
  chnset Smess, Sident
  endif
  iN = 30
  if gPopulation < 30 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize30:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 30 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize30, Dist * FlySize30)
  Sident = sprintfk("fly_ident%d", 30)
  chnset Smess, Sident
  endif
  iN = 31
  if gPopulation < 31 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize31:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 31 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize31, Dist * FlySize31)
  Sident = sprintfk("fly_ident%d", 31)
  chnset Smess, Sident
  endif
  iN = 32
  if gPopulation < 32 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize32:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 32 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize32, Dist * FlySize32)
  Sident = sprintfk("fly_ident%d", 32)
  chnset Smess, Sident
  endif
  iN = 33
  if gPopulation < 33 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize33:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 33 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize33, Dist * FlySize33)
  Sident = sprintfk("fly_ident%d", 33)
  chnset Smess, Sident
  endif
  iN = 34
  if gPopulation < 34 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize34:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 34 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize34, Dist * FlySize34)
  Sident = sprintfk("fly_ident%d", 34)
  chnset Smess, Sident
  endif
  iN = 35
  if gPopulation < 35 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize35:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 35 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize35, Dist * FlySize35)
  Sident = sprintfk("fly_ident%d", 35)
  chnset Smess, Sident
  endif
  iN = 36
  if gPopulation < 36 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize36:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 36 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize36, Dist * FlySize36)
  Sident = sprintfk("fly_ident%d", 36)
  chnset Smess, Sident
  endif
  iN = 37
  if gPopulation < 37 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize37:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 37 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize37, Dist * FlySize37)
  Sident = sprintfk("fly_ident%d", 37)
  chnset Smess, Sident
  endif
  iN = 38
  if gPopulation < 38 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize38:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 38 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize38, Dist * FlySize38)
  Sident = sprintfk("fly_ident%d", 38)
  chnset Smess, Sident
  endif
  iN = 39
  if gPopulation < 39 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize39:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 39 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize39, Dist * FlySize39)
  Sident = sprintfk("fly_ident%d", 39)
  chnset Smess, Sident
  endif
  iN = 40
  if gPopulation < 40 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize40:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 40 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize40, Dist * FlySize40)
  Sident = sprintfk("fly_ident%d", 40)
  chnset Smess, Sident
  endif
  iN = 41
  if gPopulation < 41 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize41:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 41 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize41, Dist * FlySize41)
  Sident = sprintfk("fly_ident%d", 41)
  chnset Smess, Sident
  endif
  iN = 42
  if gPopulation < 42 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize42:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 42 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize42, Dist * FlySize42)
  Sident = sprintfk("fly_ident%d", 42)
  chnset Smess, Sident
  endif
  iN = 43
  if gPopulation < 43 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize43:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 43 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize43, Dist * FlySize43)
  Sident = sprintfk("fly_ident%d", 43)
  chnset Smess, Sident
  endif
  iN = 44
  if gPopulation < 44 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize44:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 44 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize44, Dist * FlySize44)
  Sident = sprintfk("fly_ident%d", 44)
  chnset Smess, Sident
  endif
  iN = 45
  if gPopulation < 45 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize45:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 45 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize45, Dist * FlySize45)
  Sident = sprintfk("fly_ident%d", 45)
  chnset Smess, Sident
  endif
  iN = 46
  if gPopulation < 46 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize46:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 46 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize46, Dist * FlySize46)
  Sident = sprintfk("fly_ident%d", 46)
  chnset Smess, Sident
  endif
  iN = 47
  if gPopulation < 47 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize47:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 47 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize47, Dist * FlySize47)
  Sident = sprintfk("fly_ident%d", 47)
  chnset Smess, Sident
  endif
  iN = 48
  if gPopulation < 48 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize48:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 48 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize48, Dist * FlySize48)
  Sident = sprintfk("fly_ident%d", 48)
  chnset Smess, Sident
  endif
  iN = 49
  if gPopulation < 49 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize49:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 49 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize49, Dist * FlySize49)
  Sident = sprintfk("fly_ident%d", 49)
  chnset Smess, Sident
  endif
  iN = 50
  if gPopulation < 50 goto SKIP

  if Splat == 0 then
  kX = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  kY = rspline:k(-Excursion, Excursion, Liveliness, Liveliness * 2)
  Dist = rspline:k(0.5, 1.5, 0.02, 0.03)
  endif

  amp = ((kY * 0.5) / Excursion) + 0.5
  amp = scale(amp, 1, 0.1)
  sig = vco2(0.01 * amp, cpsoct(oct) * semitone((kX + kY) * 0.02), 6)

  kpan = ((kX * 0.5) / Excursion) + 0.5
  aL, aR pan2 sig, kpan
  MixL += aL
  MixR += aR

  FlySize50:k = scale((FlySize - 1) / 9, 3, 0.5)

  RefreshTrig = metro(ksmps, 50 / gMaxFlies)
  if RefreshTrig == 1 && Splat == 0 then
  Smess = sprintfk("bounds(%d, %d, %d, %d), colour(0, 0, 0, 200)", OffX + kX, OffY + kY, Dist * FlySize50, Dist * FlySize50)
  Sident = sprintfk("fly_ident%d", 50)
  chnset Smess, Sident
  endif
SKIP:                                        // escape to here when not all flies are needed

  env:k = linseg:k(0, 4, 1)                  // initial rise in amplitude
  MixL *= SwitchPort((1 - Splat), 0.5, 0.001) * env // turn audio on an off according to splat status. When splatted audio is interrupted suddenly, when unsplatted audio rises more slowly.
  MixR *= SwitchPort((1 - Splat), 0.5, 0.001) * env
  outs MixL, MixR                            // send audio to outputs
  clear MixL, MixR                           // clear audio mix variables
endin

instr 10                                     // hide all flies

  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident1"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident2"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident3"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident4"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident5"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident6"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident7"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident8"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident9"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident10"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident11"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident12"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident13"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident14"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident15"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident16"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident17"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident18"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident19"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident20"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident21"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident22"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident23"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident24"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident25"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident26"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident27"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident28"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident29"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident30"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident31"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident32"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident33"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident34"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident35"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident36"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident37"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident38"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident39"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident40"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident41"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident42"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident43"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident44"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident45"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident46"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident47"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident48"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident49"
  chnset "bounds(-100, -100, 0, 0), colour(0, 0, 0, 0)", "fly_ident50"
endin

instr 20                                     // graphically splat flies
  event_i "i", 21, 0, 0.1                    // call instrument that produces the sound effect

  // a macro that contains the code to graphically splat a single fly

  // expand macro for each fly that might be required
  if gPopulation < 1 goto SKIP
  size:i = random:i(4, 20)
  alpha:i = random:i(80, 180)
  red:i = random:i(30, 150)
  Smess:S = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident1"
  if gPopulation < 2 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident2"
  if gPopulation < 3 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident3"
  if gPopulation < 4 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident4"
  if gPopulation < 5 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident5"
  if gPopulation < 6 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident6"
  if gPopulation < 7 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident7"
  if gPopulation < 8 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident8"
  if gPopulation < 9 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident9"
  if gPopulation < 10 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident10"
  if gPopulation < 11 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident11"
  if gPopulation < 12 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident12"
  if gPopulation < 13 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident13"
  if gPopulation < 14 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident14"
  if gPopulation < 15 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident15"
  if gPopulation < 16 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident16"
  if gPopulation < 17 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident17"
  if gPopulation < 18 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident18"
  if gPopulation < 19 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident19"
  if gPopulation < 20 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident20"
  if gPopulation < 21 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident21"
  if gPopulation < 22 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident22"
  if gPopulation < 23 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident23"
  if gPopulation < 24 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident24"
  if gPopulation < 25 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident25"
  if gPopulation < 26 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident26"
  if gPopulation < 27 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident27"
  if gPopulation < 28 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident28"
  if gPopulation < 29 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident29"
  if gPopulation < 30 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident30"
  if gPopulation < 31 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident31"
  if gPopulation < 32 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident32"
  if gPopulation < 33 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident33"
  if gPopulation < 34 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident34"
  if gPopulation < 35 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident35"
  if gPopulation < 36 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident36"
  if gPopulation < 37 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident37"
  if gPopulation < 38 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident38"
  if gPopulation < 39 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident39"
  if gPopulation < 40 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident40"
  if gPopulation < 41 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident41"
  if gPopulation < 42 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident42"
  if gPopulation < 43 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident43"
  if gPopulation < 44 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident44"
  if gPopulation < 45 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident45"
  if gPopulation < 46 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident46"
  if gPopulation < 47 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident47"
  if gPopulation < 48 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident48"
  if gPopulation < 49 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident49"
  if gPopulation < 50 goto SKIP
  size = random:i(4, 20)
  alpha = random:i(80, 180)
  red = random:i(30, 150)
  Smess = sprintf("size(%d, %d), colour(%d, 0, 0, %d)", size, size, red, alpha)
  chnset Smess, "fly_ident50"
SKIP:
endin

instr 21                                     // splat sound effect
  dur:i = scale_i(rnd(1)^2, 0.15, 0.08)      // random duration
  p3 = dur                                   // assign to p3
  imin:i = random:i(8, 10)                   // minimum frequency for splat filter (in oct)
  anoise:a = dust2:a(10, 100 * gPopulation)  // some crackly noise, the density of which is dependent upon the fly population
  kcf:k = random:k(cpsoct(imin), cpsoct(imin + 3)) // cutoff frequency is a random function moving to a new value every k-cycle
  anoise = moogladder(anoise, kcf, 0.7)      // filter the crackly noise using moogladder to give it a bit of squelch
  anoise = buthp(anoise, 200)                // highpass filter to remove some of the lower frequencies
  env:a = expon:a(1, p3, 0.1)                // amplitude envelope which will give the splat sound a percussive shape
  anoise *= env                              // apply envelope
  outch 1, anoise                            // send this signal to the left channel

  anoise = dust2:a(10, 1000)                 // repeat for the left channel. Doing both channels completely seperately create a nice stereo effect
  kcf = random:k(cpsoct(imin), cpsoct(imin + 3))
  anoise = moogladder(anoise, kcf, 0.7)
  anoise = buthp(anoise, 200)
  env = expon:a(1, p3, 0.1)
  anoise *= env
  outch 2, anoise
endin

instr 1001                                   // Print and then hide instructions
  MOUSE_DOWN_LEFT:k = chnget:k("MOUSE_DOWN_LEFT") // sense left click
  EscapeTrig:k = trigger(MOUSE_DOWN_LEFT, 0.5, 0) // trigger of left click is pressed
  rel:k = release()                          // release flag - normally 0, 1 at note release
  alpha:k = transeg:k(0, 0.2, 4, 255, p3 - 0.4, 0, 255, 0.2, -4, -1) // colour alpha channel: fades in, holds, fades out

  if metro(ksmps) == 1 || rel == 1 then      // peg updates or interrupt if mouse has been clicked
  Smess1:S = sprintfk("bounds(%d, %d, 400, 17), fontcolour(0, 0, 0, %d)", (gPanelWidth * 0.5) - 200, (gPanelHeight * 0.5) - 10, alpha * (1 - rel))
  chnset Smess1, "instructions1"
  endif

  time:k = times:k()                         // note elapsed time in seconds
  if trigger(time, p3 - 0.2, 0) == 1 || EscapeTrig == 1 then // if time is up mouse has been clicked...
  event "i", 1, 0, 3600 * 24 * 7             // start swarm
  turnoff
  endif

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1001 0 3  // Instructions fade up then down (currently not working)
</CsScore>
</CsoundSynthesizer>
