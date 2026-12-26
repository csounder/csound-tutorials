<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-spatialiser-modern.csd: Spatialiser: A Source That Moves
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr set by host

gSine@global:i = ftgen(1, 0, 4096, 10, 1)
gTri@global:i = ftgen(2, 0, 4096, 7, 0, 1024, 1, 2048, -1, 1024, 0)
gLoop@global:i = ftgen(3, 0, 4096, 7, -1, 4096, 1)

instr 1
  event_i "i", 2, 0, 0.01  // fix xypad init positions

  DelCF:i = 1              // delay time filter CF used to smooth sudden changes in delay time

  kX:k init 0              // X
  kY:k init 0              // Y
  HeadX:k = 0              // Head: X
  HeadY:k = 0              // Head: Y
  Separation:k = 0.25      // Mics: Separation, 0 to 0.5
  Separation = 0.5 - Separation
  Distance:k = 0.5         // Mics: Distance, 0 to 1
  Distance = 1 - Distance
  Radius:k init 1          // Circle: Radius, 0 to 1
  CSpeed:k = 0.25          // Circle: Speed, -1 to 1
  CSpeed = (CSpeed^3) * 20
  CShape:k init 1          // Circle: C shape, 1 to 4: CURVE | STRAIGHT | LOOP | RANDOM
  CSquash:k init 0.5       // Circle: Ellipse, 0 to 1
  CSkew:k init 0.25        // Circle: Skew, 0 to 0.5
  kDoppler:k init 0.1      // Scaling: Doppler, 0 to 0.5
  Amplitude:k init 60      // Scaling: Amplitude, 0 to 240
  Panning:k init 24        // Scaling: Panning, 0 to 90
  CircleOnOff:k init 1     // Circle: On
  MicsOnOff:k init 1       // Mics on off
  HeadOnOff:k init 0       // Head on off
  FollowTime:k init 0.05   // Setup: Follow time, 0 to 1
  RvbAmt:k init 0.05       // Reverb: Amount, 0 to 1
  gRvbSize@global:k init 0.8 // Reverb: Size, 0.1 to 0.99
  gRvbDamp@global:k init 8000 // Reverb: Damping, 1000 to 20000
  RvbDiff:k = 0.8          // Reverb: Diffusion, 0 to 1
  RvbDiff = 1 - RvbDiff
  HFDistLoss:k = 7         // Scaling: High frequency loss, 0 to 10
  HFDistLoss = (10 - HFDistLoss) + 4
  PortRamp:k = linseg:k(0, 0.001, 1)
  MonoIn:k init 1          // Setup: Mono
  StereoIn:k init 0        // Setup: Stereo

  // toggle mics/head
  if changed:k(MicsOnOff) == 1 then

  endif

  // animate mic positions
  if changed:k(Separation, Distance) == 1 then

  endif

  // animate head position
  if changed:k(HeadX, HeadY) == 1 then

  endif

  // audio input
  // a1, a2       diskin2  "Amen.wav",1,0,1

  // a1        vco2     0.1, 100
  // a2        =        a1

  a1:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  a2:a = a1

  if MonoIn == 1 then
  a2 = a1
  endif

  // Circle
  if CircleOnOff == 1 then
  if CShape == 4 then
  kAX:k = limit:k(rspline:k(0.5 - Radius * 0.5, 0.5 + Radius * 0.5, CSpeed * 0.5, CSpeed * 2), 0, 1)
  kAY:k = limit:k(rspline:k(0.5 - Radius * 0.5, 0.5 + Radius * 0.5, CSpeed * 0.5, CSpeed * 2), 0, 1)
  else
  // kAX       oscil    limit:k(kRadius * kCSquash,0,0.5), kCSpeed,  i(kCShape), 0.125
  aAX:a = osciliktp(CSpeed, CShape, CSkew)
  kAX = limit:k(k(aAX) * Radius * limit:k(CSquash, 0, 0.5), -0.5, 0.5)
  // kAY       oscil    limit:k(kRadius * (1-kCSquash),0,0.5), kCSpeed, i(kCShape)
  aAY:a = osciliktp(CSpeed, CShape, k(0))
  kAY = limit:k(k(aAY) * Radius * limit:k((1 - CSquash), 0, 0.5), -0.5, 0.5)
  kAX += 0.5
  kAY += 0.5
  endif
  chnset kAX, "X"
  chnset kAY, "Y"
  else
  // Manual
  kAX = portk(kX, FollowTime * PortRamp)
  kAY = portk(kY, FollowTime * PortRamp)
  endif

  // mics
  // calculate distances to mics
  if MicsOnOff == 1 then
  ka1:k = abs((Separation) - kAX)
  ko1:k = abs((1 - Distance) - kAY)
  kh1:k = (ka1^2 + ko1^2)^0.5
  ka2:k = abs((1 - Separation) - kAX)
  kh2:k = (ka2^2 + ko1^2)^0.5
  // doppler
  kDel1:k = kh1 * kDoppler
  kDel2:k = kh2 * kDoppler
  aDel1:a = interp(kDel1)
  aDel2:a = interp(kDel2)
  a1D:a = vdelayxw(a1, (tone:a(aDel1, DelCF) + 1 / kr), 1, 16)
  a2D:a = vdelayxw(a2, (tone:a(aDel2, DelCF) + 1 / kr), 1, 16)
  // amplitude
  dB1:k = kh1 * (-Amplitude)
  dB2:k = kh2 * (-Amplitude)
  // filter
  CF1:k = scale(limit:k((1 - kh1), 0, 1), 14, HFDistLoss)
  CF2:k = scale(limit:k((1 - kh2), 0, 1), 14, HFDistLoss)
  a1D = tone(a1D, cpsoct(CF1))
  a2D = tone(a2D, cpsoct(CF2))
  // reverb send
  chnmix a1D * RvbAmt * a(ampdbfs(dB1 * RvbDiff)), "SendL"
  chnmix a2D * RvbAmt * a(ampdbfs(dB1 * RvbDiff)), "SendR"
  // amplitude scaling
  a1D *= a(ampdbfs(dB1))
  a2D *= a(ampdbfs(dB2))
  endif

  // head
  if HeadOnOff == 1 then
  HeadX = portk(HeadX, FollowTime * PortRamp)
  HeadY = portk(HeadY, FollowTime * PortRamp)
  // distance
  ka:k = abs(HeadX - kAX)
  ko:k = abs(HeadY - kAY)
  kh:k = (ka^2 + ko^2)^0.5
  Ang:k = taninv(ko / ka)
  Ang = (1 - (Ang / (3.1415927 * 0.5))) * (kAX > HeadY ? 1 : -1) // -1 to 1
  IAT1:k = limit:k(Ang, 0, 1) * 0.007
  IAT2:k = limit:k(Ang + 1, 0, 1) * 0.007
  // doppler
  Del:k = kh * kDoppler
  aDel1 = interp(Del + IAT1)
  aDel2 = interp(Del + IAT2)
  a1D = vdelayxw(a1, (tone:a(aDel1, DelCF) + 1 / kr), 1, 16)
  a2D = vdelayxw(a2, (tone:a(aDel2, DelCF) + 1 / kr), 1, 16)
  // panning
  Dist:k = abs(HeadY - kAY)
  Dist = Panning - ((Dist^0.5) * Panning)
  kPan:k = tanh((HeadX - kAX) * Dist)
  kPan = (kPan * 0.5) + 0.5
  a1D *= a(kPan)
  a2D *= a(1 - kPan)
  // amplitude
  kdB:k = kh^3 * (-Amplitude)
  // filter
  kCF:k = scale(limit:k((1 - kh), 0, 1), 14, HFDistLoss)
  a1D = tone(a1D, cpsoct(kCF))
  a2D = tone(a2D, cpsoct(kCF))
  // reverb send
  chnmix a1D * RvbAmt * a(ampdbfs(dB1 * RvbDiff)), "SendL"
  chnmix a2D * RvbAmt * a(ampdbfs(dB1 * RvbDiff)), "SendR"
  // amplitude scaling
  a1D *= a(ampdbfs(kdB))
  a2D *= a(ampdbfs(kdB))
  endif

  outs a1D * 4.9, a2D * 4.9

endin

instr 2                    // initialise xypads
  chnset k(0.501), "X"
  chnset k(0.501), "Y"
  chnset k(0.501), "HeadX"
  chnset k(0.501), "HeadY"
endin

instr 99
  In1:a = chnget:a("SendL")
  In2:a = chnget:a("SendR")
  chnclear "SendL"
  chnclear "SendR"
  a1:a, a2:a reverbsc In1, In2, gRvbSize, gRvbDamp
  outs a1 * 4.9, a2 * 4.9
endin
</CsInstruments>
<CsScore>
i 1  0 40
i 99 0 40
</CsScore>
</CsoundSynthesizer>
