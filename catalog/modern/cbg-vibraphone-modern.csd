<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-vibraphone-modern.csd: Vibraphone
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

// initial position of controller

// UDO that defines a single mode partial (recursive according to members in function table)
opcode ModePartial, a, aiikio
  Imp:a, CPS:i, BSus:i, Sus:k, Ratios:i, iCount:i xin   // read in variables
  CPSL:i = CPS * table:i(iCount, Ratios)                // derive freq value for this partial
  iQL:i = table:i(iCount, Ratios + 1) * 2               // derive Q value for this partial
  dBL:i = table:i(iCount, Ratios + 2)                   // derive dB value for this partial

  aMode:a = mode(Imp * ampdbfs(dBL), CPSL, iQL * Sus * BSus) // create mode filter
  if iCount < ftlen(Ratios) then                        // if more partials are needed...
  Mix:a = ModePartial(Imp, CPS, BSus, Sus, Ratios, iCount + 1) // conditionally call UDO again
  endif
  xout aMode + Mix                                      // mix subsequent partials with partials form this recursion and send back to caller instrument
endop

// function tables containing modal ratios, Q values and dB values
// Must be in this order: Ratios, Qs, Amps(dBs)
// Must all contain the same number of members
gVibesRatios@global:i = ftgen(0, 0, 0, -2, 174.614 / 174.614, 523.842 / 174.614, 698.456 / 174.614, 1966 / 174.614, 3477 / 174.614, 3687 / 174.614, 4641 / 174.614, 5818 / 174.614, 6651 / 174.614, 8888 / 174.614, 11387 / 174.614)
gVibesQs@global:i = ftgen(0, 0, 0, -2, 3000, 3000, 2000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000)
gVibesdBs@global:i = ftgen(0, 0, 0, -2, -15, -30, -18, -11, -25, -19, -20, -22, -25, -26, -27)

// damper pedal envelope
gEnv@global:i = ftgen(0, 0, 4096, 16, 0, 128, 4, 1, 4096 - 128, -4, 0)

instr 1

  CPS:i = cpsmidinn(p4)                                 // read in MIDI note pitch in cycles per second
  Vel:i = 1 * (p5 / 127)                                // read in MIDI velocity

  // Mallet
  MalletMix:i = 2                                       // Mallet: Prominence, 0 to 4
  Vel = Vel * 0.8 + 0.2                                 // map velocity range
  MSize:i = 2^((0.5 * 2) - 1)                           // read in mallet size widget and remap the value
  Env:k = expon:k(1, 0.01 * MSize, 0.001)               // a quickly decaying amplitude envelope for the impulse sound
  Imp:a = rand:a(Env * Vel^2 * 0.3 * ampdbfs(rnd:i(3))) // generate some noise
  Imp = buthp(Imp, CPS * 0.5)                           // remove some low frequencies
  MHardness:i = 0.75                                    // Mallet: Hardness, 0 to 1
  iCF:i = (MHardness * 5) + 7.5 + rnd:i(0.5)            // lowpass filter cutoff frequency for mallet sound, controls nature of mallet/beater
  Imp = butlp(Imp * ampdbfs((1 - MHardness) * 16), cpsoct(iCF) * Vel^3) // remove high frequencies according to the note velocity

  // Pedal Damper Noise
  kRMS:k init 0
  if trigger:k(release:k(), 0.5, 0) == 1 then
  RelRMS:k = kRMS
  endif
  PTime:i = 0.1                                         // Pedal: Time, 0.01 to 0.2
  PMix:i = 1                                            // Pedal: Noise, 0 to 4
  RelIndx:a = linsegr:a(0, PTime, 1)
  RelEnv:a = tablei:a(RelIndx, gEnv, 1, 0, 0)
  Rel:a = rand:a(RelEnv)
  Rel = butlp(Rel, 200)
  Rel = buthp(Rel, 80)
  Rel *= RelRMS * PMix

  // Bars
  BSus:i = 0                                            // Bars: Sustain, -2 to 2
  BSus = 2^BSus
  BRel:i = 0.01                                         // Bars: Release, 0.005 to 0.05
  BLev:k init 1                                         // Bars: Level, 0 to 2
  Sus:k = linsegr:k(1, 0.1, BRel)                       // damping upon note release
  xtratim (174.614 * BRel * BSus) / (CPS * 0.01) + 0.1  // extend duration to allow note releases to complete
  // call mode partials... (a recursive UDO)
  Mix:a = ModePartial(Imp + Rel, CPS, BSus, Sus, gVibesRatios)
  Mix += Imp * MalletMix                                // mix in the mallet sound
  Mix *= a(BLev)
  kRMS = rms(Mix)

  // slightly pan notes according to their note number
  iPan:i = (p4 / 127) * 0.7 + 0.15
  aL:a = Mix * (1 - iPan)
  aR:a = Mix * iPan

  // send some signal to the reverb instrument
  chnmix aL, "SendL"                                    // some some signal to the reverb instrument using a named 'channel'
  chnmix aR, "SendR"

endin

instr 2                                                 // vibrato, reverb and audio output
  // read in sent audio
  aL:a = chnget:a("SendL")
  aR:a = chnget:a("SendR")
  // clear channels
  chnclear "SendL"
  chnclear "SendR"

  // modulation controller (mod wheel)
  kVibrato:k = 0                                        // Vibrato: Vibrato, 0 to 1
  VDepth:k init 0.5                                     // Vibrato: Depth, 0.2 to 1
  VRate:k init 4.2                                      // Vibrato: Rate, 0.5 to 11

  kMod:k init 0                                         // controller 1, 0 to 1
  if changed:k(kMod) == 1 then
  chnset kMod, "Vibrato"
  endif
  // smooth changes made to the mod wheel
  kVibrato = port(kVibrato, 0.05, 0)
  // modulation (Vibrato function
  aMod:a = poscil:a(kVibrato, VRate * kVibrato)
  Trm:a = (aMod * VDepth) + 1
  aL *= Trm
  aR *= Trm

  // Doppler
  Dep:k = 0.0001
  Dop:a = (aMod * Dep) + Dep + ksmps / sr

  BufL:a delayr ksmps / sr + 0.001
  TapL:a = deltapi(Dop)
  delayw aL

  BufR:a delayr ksmps / sr + 0.001
  TapR:a = deltapi(Dop)
  delayw aR

  outs TapL * 2.4, TapR * 2.4

  // reverb
  RDist:k init 0.6                                      // Room: Distance, 0 to 1
  RSize:k init 0.4                                      // Room: Size, 0.3 to 0.7
  RColour:k init 3000                                   // Room: Colour, 500 to 8000

  aL, aR reverbsc TapL * RDist, TapR * RDist, RSize, RColour // stereo reverb
  outs aL * 2.4, aR * 2.4

endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...
i 2 0 36
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
