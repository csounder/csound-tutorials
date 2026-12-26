<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-superformula-shaper-modern.csd: Shaped by a Superformula
// Øyvind Brandtsegg. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gview@global:i = ftgen(1, 0, 256, 10, 0)

instr 1
  a1:a = diskin2:a("celloop1.wav", 1, 0, 1) // the live input
  a2:a = diskin2:a("celloop1.wav", 1, 0, 1) // the live input
  inlevel:k init 1   // inlevel, 0 to 2
  a1 = a1 * inlevel
  a2 = a2 * inlevel
  ka:k init 2        // a, 0.5 to 5
  kb:k init 2        // b, 0.5 to 5
  km1:k = 2          // m1, 1 to 20
  km2:k = 2          // m2, 1 to 20
  mlink:k init 0     // mlink
  if mlink > 0 then

  endif
  mint:k init 0      // mint
  if mint > 0 then
  km1 = int(km1)

  km2 = int(km2)
  endif
  kn1:k init 2       // n1, 1 to 20
  kn2:k init 2       // n2, 1 to 20
  kn3:k init 2       // n3, 1 to 20
  nlink:k init 0     // nlink
  if nlink > 0 then

  endif

  // for normalization and wave display:
  // make a parallel signal process, running a sine wave through the shaper
  // measure the output amp if this, and use that to recalculate a normalization factor for the audio process
  // the sine wave can also be used as a waveshaper shape plot
  refcps:i = 100
  ref:a = oscil:a(inlevel * 0.63, refcps)

  formula:k init 5   // formula, 1 to 6: super | ginger | poly | cheb | ikeda | ikeda2
  formulaupdate:k = changed(formula)
  if formula == 1 then
  // superformula
  if formulaupdate > 0 then
  // gui updates

  endif

  ay1:a = (((abs(cos((a1 * 3.1415927 * 2 * km1) / 4) / ka)^kn2)+
  abs(sin((a1 * 3.1415927 * 2 * km2) / 4) / kb)^kn3)^(-1 / kn1)) / (3.1415927 * 2)
  ay2:a = (((abs(cos((a2 * 3.1415927 * 2 * km1) / 4) / ka)^kn2)+
  abs(sin((a2 * 3.1415927 * 2 * km2) / 4) / kb)^kn3)^(-1 / kn1)) / (3.1415927 * 2)
  y_ref:a = (((abs(cos((ref * 3.1415927 * 2 * km1) / 4) / ka)^kn2)+
  abs(sin((ref * 3.1415927 * 2 * km2) / 4) / kb)^kn3)^(-1 / kn1)) / (3.1415927 * 2)

  elseif formula == 2 then
  // gingerbreadman map hack
  // adapted by Oeyvind from the map at https://demonstrations.wolfram.com/VariationsOfTheGingerbreadmanMap/
  // sin(x) in the formula is replaced with sin(a1*3.1415927*2), adding the phase scaling parameter am1
  // sin(y) in the formula is replaced with cos(a1*3.1415927*2), adding the phase scaling parameter am2
  // the (1+lambda/1000) in the formula is replaced with (an1*5), by emprirical experimentation
  if formulaupdate > 0 then
  // gui updates

  endif

  an1:a = interp(tonek(kn1, 1))
  am1:a = interp(tonek(km1, 1))
  am2:a = interp(tonek(km2, 1))
  ay1 = sin(a1 * 3.1415927 * 2 * am1) + (an1 * 5) * cos(a1 * 3.1415927 * 2 * am2)
  ay2 = sin(a2 * 3.1415927 * 2 * am1) + (an1 * 5) * cos(a2 * 3.1415927 * 2 * am2)
  y_ref = sin(ref * 3.1415927 * 2 * am1) + (an1 * 5) * cos(ref * 3.1415927 * 2 * am2)
  ay1 = ay1 * ampdbfs(-((am2) + (an1 * am2 * 0.05)))
  ay2 = ay2 * ampdbfs(-((am2) + (an1 * am2 * 0.05)))
  y_ref = y_ref * ampdbfs(-((am2) + (an1 * am2 * 0.05)))
  endif

  if formula == 3 then
  // polynomial Csound opcode
  if formulaupdate > 0 then
  // gui updates

  endif

  ay1 = polynomial(a1, 0, ka, kb, km1, km2, kn1, kn2, kn3)
  ay2 = polynomial(a2, 0, ka, kb, km1, km2, kn1, kn2, kn3)
  y_ref = polynomial(ref, ka, kb, km1, km2, kn1, kn2, kn3)
  endif

  if formula == 4 then
  // chebyshevpoly Csound opcode
  if formulaupdate > 0 then
  // gui updates

  endif

  ay1 = chebyshevpoly(a1, 0, ka, kb, km1, km2, kn1, kn2, kn3)
  ay2 = chebyshevpoly(a2, 0, ka, kb, km1, km2, kn1, kn2, kn3)
  y_ref = chebyshevpoly(ref, ka, kb, km1, km2, kn1, kn2, kn3)
  endif

  if formula == 5 then
  // Ikeda map: https://en.wikipedia.org/wiki/Ikeda_map
  // original: A, B, C are parameters,
  // zn is the electrical field and we replace that with our phase value (audio in)
  // zn = a + b*zn*e^i(abs(zn^2)+c)
  // since A is just an offset and C is just an inconvenient amp scaling they are omitted
  if formulaupdate > 0 then
  // gui updates

  endif

  am1 = interp(tonek(km1, 1))
  am2 = interp(tonek(km2, 1))
  ay1 = kb * sin(a1 * 3.1415927 * 2 * am1) * exp(cos(a1 * 3.1415927 * 2 * am2)^2)
  ay2 = kb * sin(a2 * 3.1415927 * 2 * am1) * exp(cos(a2 * 3.1415927 * 2 * am2)^2)
  y_ref = kb * sin(ref * 3.1415927 * 2 * am1) * exp(cos(ref * 3.1415927 * 2 * am2)^2)
  endif

  if formula == 6 then
  // Ikeda map: https://en.wikipedia.org/wiki/Ikeda_map
  // 2d version of the above
  // U is the only parameter,
  // u(xn*cos(tn)-yn*sin(tn)
  // u = ka, t = 0.4-(6/1+xn^2+yn^2)
  // xn in the formula is replaced with sin(a1*3.1415927*2), adding the phase scaling parameter am1
  // yn in the formula is replaced with cos(a1*3.1415927*2), adding the phase scaling parameter am2
  if formulaupdate > 0 then
  // gui updates

  endif

  am1 = interp(tonek(km1, 1))
  am2 = interp(tonek(km2, 1))
  an1 = interp(tonek(kn1, 1))
  an2:a = interp(tonek(kn2, 1))
  at1:a = 0.4 - (6 / (1 + sin(a1 * 3.1415927 * 2 * an1)^2 + cos(a1 * 3.1415927 * 2 * an2)^2))
  ay1 = kb * (sin(a1 * 3.1415927 * 2 * am1) * cos(at1) - cos(a1 * 3.1415927 * 2 * am2) * sin(at1))
  at2:a = 0.4 - (6 / (1 + sin(a2 * 3.1415927 * 2 * an1)^2 + cos(a2 * 3.1415927 * 2 * an2)^2))
  ay2 = kb * (sin(a2 * 3.1415927 * 2 * am1) * cos(at2) - cos(a2 * 3.1415927 * 2 * am2) * sin(at2))
  tref:a = 0.4 - (6 / (1 + sin(ref * 3.1415927 * 2 * an1)^2 + cos(ref * 3.1415927 * 2 * an2)^2))
  y_ref = kb * (sin(ref * 3.1415927 * 2 * am1) * cos(tref) - cos(ref * 3.1415927 * 2 * am2) * sin(tref))

  endif

  pol:k init 0       // polar
  if pol > 0 then
  ay1 = ay1 * sin(a1 * 3.1415927 * 2)
  ay2 = ay2 * sin(a2 * 3.1415927 * 2)
  y_ref = y_ref * sin(ref * 3.1415927 * 2)
  else
  ay1 = dcblock(ay1)
  ay2 = dcblock(ay2)
  y_ref = dcblock(y_ref)
  endif

  outlevel:k init 1  // outlevel, 0 to 2
  norm_amp:k init 1
  // printk 1, knorm_amp
  norm:k init 0      // norm
  norm_amp = norm > 0 ? norm_amp : 1
  ay1 *= outlevel * norm_amp
  ay2 *= outlevel * norm_amp
  y_ref *= outlevel * norm_amp

  lim:k init 0       // lim
  if lim > 0 then
  ay1 = clip(ay1, 0, 0.95)
  ay2 = clip(ay2, 0, 0.95)
  ref_lim:k init 0   // ref_lim
  if ref_lim > 0 then
  y_ref = clip(y_ref, 0, 0.95)
  endif
  endif

  // oscilloscope and ref amp
  ptr:a = phasor:a(refcps)
  tablew y_ref, ptr, gview, 1, 0, 1
  amp_ref:k = rms(ref)
  amp_yref:k = rms(y_ref)
  if metro(refcps / 10) == 1 then
  // printk2 kamp_ref

  endif
  norm2:k init 0     // norm2
  norm_exp:k = norm2 > 0 ? tonek((norm * 2) + 1, 1) : 1

  outs ay1 * 0.22, ay2 * 0.22
endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
