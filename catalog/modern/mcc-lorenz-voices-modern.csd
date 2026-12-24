<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-lorenz-voices-modern.csd: Three Lorenz Attractors
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gPanel_Width@global:i = 1000
gPanel_Height@global:i = 550
gHalfSine@global:i = ftgen(0, 0, 4096, -19, 0.5, 1, 0, 0)

instr 1

  RedBall:k init 1
  if changed(RedBall) == 1 then
  if RedBall == 1 then
  chnset "visible(1)", "IndicatorBallRed"
  event "i", "Red", 0, -1
  else
  turnoff2 "Red", 0, 1
  chnset "visible(0)", "IndicatorBallRed"
  endif
  endif
  GreenBall:k init 1
  if changed(GreenBall) == 1 then
  if GreenBall == 1 then
  chnset "visible(1)", "IndicatorBallGreen"
  event "i", "Green", 0, -1
  else
  turnoff2 "Green", 0, 1
  chnset "visible(0)", "IndicatorBallGreen"
  endif
  endif
  BlueBall:k init 1
  if changed(BlueBall) == 1 then
  if BlueBall == 1 then
  chnset "visible(1)", "IndicatorBallBlue"
  event "i", "Blue", 0, -1
  else
  turnoff2 "Blue", 0, 1
  chnset "visible(0)", "IndicatorBallBlue"
  endif
  endif

endin

instr Red                                                 // red / fof instrument
  ksv:k init 2
  krv:k init 40
  kbv:k init 0.663
  kh:k init 0.00002
  restart:k init 0
  restart = trigger(restart, 0.5, 0)
  skip:k init 0
  if changed(restart, skip) == 1 then
  reinit UPDATE
  endif
UPDATE:
  ax:a, ay:a, az:a lorenz ksv, krv, kbv, kh, (rnd(1) * 2) - 1, (rnd(1) * 2) - 1, rnd(1), i(skip)
  rireturn
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)
  x_scal:k init 0.03
  y_scal:k init 0.03
  z_scal:k init 0.01
  kx *= x_scal
  ky *= y_scal
  kz *= z_scal
  x_norm:k = limit:k(kx + 0.5, 0, 1)
  y_norm:k = limit:k(ky + 0.5, 0, 1)
  z_norm:k = limit:k(kz, 0, 1)
  if metro(32) == 1 then
  rel:k = release()
  Smsg:S = sprintfk("visible(%d), pos(%d, %d), size(%d, %d)", 1 - rel, (gPanel_Width * 0.5) + (kx * gPanel_Width * 0.6), (gPanel_Height * 0.5) + (ky * gPanel_Height * 0.5), 1 + (kz^2) * 200, 1 + (kz^2) * 200)
  chnset Smsg, "IndicatorBallRed"
  endif
  // sonify
  NumMin:k = 4
  NumMax:k = 72
  num:k = scale(x_norm, NumMax, NumMin)
  num = limit:k(num, NumMin, NumMax)
  kpan:k = scale(x_norm, 0, 1)
  kpan = limit:k(kpan, 0, 1)
  CFmin:k = 6
  CFmax:k = 10
  cfoct:k = scale(1 - y_norm, CFmax, CFmin)               // invert
  cfoct = limit:k(cfoct, CFmin, CFmax)
  kamp:k = scale(z_norm, 1, 0)
  kamp = limit:k(kamp, 0, 1)
  aamp:a = interp(kamp)
  env:a = linsegr:a(1, 0.1, 0)
  kamp = tablei:k(x_norm, gHalfSine, 1)
  kamp = pow:k(kamp, 0.5)
  gsine@global:i = ftgenonce(0, 0, 1024, 10, 1)           // sine wave
  gexp@global:i = ftgenonce(0, 0, 1024, 19, 0.5, 0.5, 270, 0.5) // exponential curve
  // sound is produced by the FOF opcode:
  // asig  FOF  gkamp  |      kfund      |      kform    | gkoct | gkband | gkris | gkdur | gkdec | iolaps | ifna |  ifnb |  itotdur
  sig:a = fof(0.2 * kamp, cpsmidinn(num), cpsoct(cfoct), 0, 100, 0.003, 0.1, 0.07, 500, gsine, gexp, 3600)
  sig *= aamp * env
  aL:a, aR:a pan2 sig, kpan
  outs aL * 4.2, aR * 4.2
endin

instr Green                                               // green / vco moogladder
  ksv:k init 2
  krv:k init 40
  kbv:k init 0.663
  kh:k init 0.00002
  restart:k init 0
  restart = trigger(restart, 0.5, 0)
  skip:k init 0
  if changed(restart, skip) == 1 then
  reinit UPDATE
  endif
UPDATE:
  ax:a, ay:a, az:a lorenz ksv, krv, kbv, kh, (rnd(1) * 2) - 1, (rnd(1) * 2) - 1, rnd(1), i(skip)
  rireturn
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)
  x_scal:k init 0.03
  y_scal:k init 0.03
  z_scal:k init 0.01
  kx *= x_scal
  ky *= y_scal
  kz *= z_scal
  x_norm:k = limit:k(kx + 0.5, 0, 1)
  y_norm:k = limit:k(ky + 0.5, 0, 1)
  z_norm:k = limit:k(kz, 0, 1)
  if metro(32) == 1 then
  rel:k = release()
  Smsg:S = sprintfk("visible(%d), pos(%d, %d), size(%d, %d)", 1 - rel, (gPanel_Width * 0.5) + (kx * gPanel_Width * 0.6), (gPanel_Height * 0.5) + (ky * gPanel_Height * 0.5), 1 + (kz^2) * 200, 1 + (kz^2) * 200)
  chnset Smsg, "IndicatorBallGreen"
  endif
  // sonify
  NumMin:k = 24
  NumMax:k = 96
  num:k = scale(x_norm, NumMax, NumMin)
  num = limit:k(num, NumMin, NumMax)
  kpan:k = scale(x_norm, 0, 1)
  kpan = limit:k(kpan, 0, 1)
  CFmin:k = 8
  CFmax:k = 10
  cfoct:k = scale(1 - y_norm, CFmax, CFmin)               // invert
  cfoct = limit:k(cfoct, CFmin, CFmax)
  kamp:k = scale(z_norm, 1, 0)
  kamp = limit:k(kamp, 0, 1)
  env:a = linsegr:a(1, 0.1, 0)
  aamp:a = interp(kamp)
  kamp = tablei:k(x_norm, gHalfSine, 1)
  kamp = pow:k(kamp, 0.5)
  sig:a = vco2(kamp * 0.2, cpsmidinn(num), 2, 0.5)
  sig = moogladder(sig, cpsoct(cfoct), 0.6)
  sig *= aamp * env
  aL:a, aR:a pan2 sig, kpan
  outs aL * 4.2, aR * 4.2
endin

gwfn@global:i = ftgen(1, 0, 131072, 10, 1)                // waveform used by the hsboscil oscillator
goctfn@global:i = ftgen(0, 0, 4096, -19, 1, 0.5, 270, 0.5) // a hanning-type window

instr Blue                                                // blue / hsbocil
  ksv:k init 2
  krv:k init 40
  kbv:k init 0.663
  kh:k init 0.00002
  restart:k init 0
  restart = trigger(restart, 0.5, 0)
  skip:k init 0
  if changed(restart, skip) == 1 then
  reinit UPDATE
  endif
UPDATE:
  ax:a, ay:a, az:a lorenz ksv, krv, kbv, kh, (rnd(1) * 2) - 1, (rnd(1) * 2) - 1, rnd(1), i(skip)
  rireturn
  kx:k = downsamp(ax)
  ky:k = downsamp(ay)
  kz:k = downsamp(az)
  x_scal:k init 0.03
  y_scal:k init 0.03
  z_scal:k init 0.01
  kx *= x_scal
  ky *= y_scal
  kz *= z_scal
  x_norm:k = limit:k(kx + 0.5, 0, 1)
  y_norm:k = limit:k(ky + 0.5, 0, 1)
  z_norm:k = limit:k(kz, 0, 1)
  if metro(32) == 1 then
  rel:k = release()
  Smsg:S = sprintfk("visible(%d), pos(%d, %d), size(%d, %d)", 1 - rel, (gPanel_Width * 0.5) + (kx * gPanel_Width * 0.6), (gPanel_Height * 0.5) + (ky * gPanel_Height * 0.5), 1 + (kz^2) * 200, 1 + (kz^2) * 200)
  chnset Smsg, "IndicatorBallBlue"
  endif
  // sonify
  ToneMin:k = -4
  ToneMax:k = 4
  ktone:k = scale(x_norm, ToneMax, ToneMin)
  kpan:k = scale(x_norm, 0, 1)
  kpan = limit:k(kpan, 0, 1)
  BriteMin:k = -2
  BriteMax:k = 4
  brite:k = scale(1 - y_norm, BriteMax, BriteMin)         // invert
  brite = limit:k(brite, BriteMin, BriteMax)
  kamp:k = scale(z_norm, 1, 0)
  kamp = limit:k(kamp, 0, 1)
  env:a = linsegr:a(1, 0.1, 0)
  aamp:a = interp(kamp)
  kamp = tablei:k(x_norm, gHalfSine, 1)
  kamp = pow:k(kamp, 0.5)
  basfreq:i = 100
  octcnt:i = 2
  iphs:i = 0
  sig:a = hsboscil(kamp * 0.2, ktone, brite, basfreq, gwfn, goctfn, octcnt, iphs) // CREATE AN hsboscil TONE
  sig *= aamp * env
  aL:a, aR:a pan2 sig, kpan
  outs aL * 4.2, aR * 4.2
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
