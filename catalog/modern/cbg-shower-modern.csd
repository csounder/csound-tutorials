<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-shower-modern.csd: Shower with a Squeaking Tap
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSfn@global:i = ftgen(0, 0, 262144, 10, 1)                // source waveform for the fof2 burbles (a sine wave)
gAttDec@global:i = ftgen(0, 0, 262144, 16, 0, 262144, 4, 1) // envelope shape for fof2 grains

instr 1

  // read in widgets
  Drips:k = chnget:k("Drips")
  gDripsDens@global:k init 3                              // DripsDens, 0 to 600
  DripsDur:k = 0.5                                        // DripsDur, 0.2 to 2
  DripsDur *= 0.01
  DripsDur = DripsDur * 2^(exprand:k(0.3))
  DripsPitch:k init 2000                                  // DripsPitch, 1000 to 8000
  DripsDiverg:k init 1                                    // DripsDiverg, 0 to 8

  gDripNum@global:k init 1
  Trig:k = dust:k(1, limit:k(gDripsDens, 0, 50))
  schedkwhen Trig, 0, 0, 2, 0, 1, gDripNum

  // drips

  iPan:i = 0.2
  Fund:k = DripsPitch
  Diverg:k = bexprnd:k(DripsDiverg)
  Fund *= 2^Diverg

  dur:k = linrand:k(DripsDur)
  dur += DripsDur * 0.5

  ris:k = dur * 0.2
  dec:k = dur * 0.8

  Dens:k = randomi:k(gDripsDens * 0.5, gDripsDens * 2, gDripsDens, 1)

  Amp:k = linrand:k(6.4)

  Gliss:k = exprand:k(0.4 * 0.2)
  Gliss += 8 * 0.2

  band:k = 10

  Dripsle:a = fof2((ampdbfs(1.6) - ampdbfs(Amp)) * 0.2, Dens, Fund, 0, band, ris, dur, dec, 5000, gSfn, gAttDec, 3600, 0, Gliss)
  aL:a, aR:a pan2 Dripsle, 0.5 - iPan
  outs aL * 6.2, aR * 6.2
  chnmix aL, "SendL"
  chnmix aR, "SendR"
  Fund = DripsPitch
  Diverg = bexprnd:k(DripsDiverg)
  Fund *= 2^Diverg

  dur = linrand:k(DripsDur)
  dur += DripsDur * 0.5

  ris = dur * 0.2
  dec = dur * 0.8

  Dens = randomi:k(gDripsDens * 0.5, gDripsDens * 2, gDripsDens, 1)

  Amp = linrand:k(6.4)

  Gliss = exprand:k(0.4 * 0.2)
  Gliss += 8 * 0.2

  band = 10

  Dripsle = fof2((ampdbfs(1.6) - ampdbfs(Amp)) * 0.2, Dens, Fund, 0, band, ris, dur, dec, 5000, gSfn, gAttDec, 3600, 0, Gliss)
  aL, aR pan2 Dripsle, 0.5 + iPan
  outs aL * 6.2, aR * 6.2
  chnmix aL, "SendL"
  chnmix aR, "SendR"

  // roar

  Roar:a = dust2:a(rspline(2, 2.4, 2, 3), rspline:k(1500, 2000, 2, 3) * (gDripsDens / 600))
  Roar = butbp(Roar, 500, 500 * 5)
  kCF:k = rspline:k(1200, 2000, 4, 1)
  Roar = tone(Roar, kCF)
  outch 1, Roar * (gDripsDens / 600)
  Roar = dust2:a(rspline(2, 2.4, 2, 3), rspline:k(1500, 2000, 2, 3) * (gDripsDens / 600))
  Roar = butbp(Roar, 500, 500 * 5)
  kCF = rspline:k(1200, 2000, 4, 1)
  Roar = tone(Roar, kCF)
  outch 2, Roar * (gDripsDens / 600)

endin

// Draw drips
instr 2
  Height:k = line:k(0, p3, 245)
  Range:i = trirand:i(10 * limit:i(i(gDripsDens)^0.25, 0, 50))
  iX:i = 200
  kX:k = transeg:k(iX, p3, -4, iX + Range)

  Size:i = random:i(2, 6)

  SID:S = sprintfk("Drip_ident%d", p4)

  gDripNum init (p4 + 1) % 100
endin

// squeaky tap
instr 10

  DripsDensPrev:k init 0
  Change:k = abs(gDripsDens - DripsDensPrev)
  DripsDensPrev = delayk(gDripsDens, 0.1)
  Change = port(Change, 0.01)
  Change = limit:k(Change, 0, 1)

  if timeinsts() < 0.2 then
  Change = 0
  endif

  pos:k = 0.2
  gPosModDep@global:k = 0.4
  gPosModRte@global:k = 9
  PosMod:k = rspline:k(-gPosModDep, gPosModDep, gPosModRte * 0.5, gPosModRte)
  pos = limit:k(pos + PosMod, 0, 1)
  pos *= Change

  bowpres:k = 12

  cps:k = rspline:k(300, 350, 2, 4)
  ggain@global:k = 0.8
  gconst@global:k = 0.999
  bowedbar:a = wgbowedbar(k(0), cps, pos, bowpres, ggain, i(gconst), 0, 0, 20)

  bowedbar *= 1.2 * Change
  bowedbar *= oscili:a(1, 333)
  bowedbar = butbp(bowedbar, 2000, 2000)
  kRndDelL:k = rspline:k(0, 0.01, 0.4, 0.8)
  kRndDelR:k = rspline:k(0, 0.01, 0.4, 0.8)
  kRndDelL = limit:k(kRndDelL, 0, 0.01)
  kRndDelR = limit:k(kRndDelR, 0, 0.01)
  aRndDelL:a = interp(kRndDelL)
  aRndDelR:a = interp(kRndDelR)
  aL:a = vdelay(bowedbar, 0.1 + (aRndDelL * 1000), 0.1 + 10)
  aR:a = vdelay(bowedbar, 0.1 + (aRndDelR * 1000), 0.1 + 10)

  outs aL * 6.2, aR * 6.2
  chnmix aL, "SendL"
  chnmix aR, "SendR"
endin

instr 99
  InL:a = chnget:a("SendL")
  InR:a = chnget:a("SendR")
  chnclear "SendL"
  chnclear "SendR"
  aL:a, aR:a reverbsc InL, InR, 0.45, 1500
  outs aL * 6.2, aR * 6.2
endin
</CsInstruments>
<CsScore>
i 1  0 36  // play a long note...
i 10 0 0.1  // INITIALISES THE ALGORITHM (OTHERWISE THE FIRST NOTE PLAYED DOESN'T SOUND)
i 10 1 36
i 99 0 36  // play a long note...
</CsScore>
</CsoundSynthesizer>
