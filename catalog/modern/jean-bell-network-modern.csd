<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-bell-network-modern.csd: The Sounds of the Old Telephone Network
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, -11, -2, 0, 8, 0, 0, 1, 5, 0, 7, 0, 9, 0)

opcode m_scene_bell_mf(Skey:S):a

  // Set up basic variables
  kFreq1:k init 0
  kFreq2:k init 0

  // Set up ftables with the necessary frequencies
  iFreq1:i = ftgenonce(0, 0, 13, -2, 1100, 1300, 700, 700, 900, 700, 900, 1100, 700, 900, 1100, 1300, 1500)
  iFreq2:i = ftgenonce(0, 0, 13, -2, 1700, 1700, 900, 1100, 1100, 1300, 1300, 1300, 1500, 1500, 1500, 1500, 1700)

  // Create a sine wave
  Sine:i = ftgenonce(0, 0, 32768, 10, 1)

  // Check key and set frequencies
  if (strcmp(Skey, "KP") == 0) then
  kFreq1 = table:k(0, iFreq1, 0)
  kFreq2 = table:k(0, iFreq2, 0)
  elseif (strcmp(Skey, "KP2") == 0) then
  kFreq1 = table:k(1, iFreq1, 0)
  kFreq2 = table:k(1, iFreq2, 0)
  elseif (strcmp(Skey, "1") == 0) then
  kFreq1 = table:k(2, iFreq1, 0)
  kFreq2 = table:k(2, iFreq2, 0)
  elseif (strcmp(Skey, "2") == 0) then
  kFreq1 = table:k(3, iFreq1, 0)
  kFreq2 = table:k(3, iFreq2, 0)
  elseif (strcmp(Skey, "3") == 0) then
  kFreq1 = table:k(4, iFreq1, 0)
  kFreq2 = table:k(4, iFreq2, 0)
  elseif (strcmp(Skey, "4") == 0) then
  kFreq1 = table:k(5, iFreq1, 0)
  kFreq2 = table:k(5, iFreq2, 0)
  elseif (strcmp(Skey, "5") == 0) then
  kFreq1 = table:k(6, iFreq1, 0)
  kFreq2 = table:k(6, iFreq2, 0)
  elseif (strcmp(Skey, "6") == 0) then
  kFreq1 = table:k(7, iFreq1, 0)
  kFreq2 = table:k(7, iFreq2, 0)
  elseif (strcmp(Skey, "7") == 0) then
  kFreq1 = table:k(8, iFreq1, 0)
  kFreq2 = table:k(8, iFreq2, 0)
  elseif (strcmp(Skey, "8") == 0) then
  kFreq1 = table:k(9, iFreq1, 0)
  kFreq2 = table:k(9, iFreq2, 0)
  elseif (strcmp(Skey, "9") == 0) then
  kFreq1 = table:k(10, iFreq1, 0)
  kFreq2 = table:k(10, iFreq2, 0)
  elseif (strcmp(Skey, "0") == 0) then
  kFreq1 = table:k(11, iFreq1, 0)
  kFreq2 = table:k(11, iFreq2, 0)
  elseif (strcmp(Skey, "ST") == 0) then
  kFreq1 = table:k(12, iFreq1, 0)
  kFreq2 = table:k(12, iFreq2, 0)
  endif

  // Set up volume envelope
  if ((strcmp(Skey, "KP") == 0) || (strcmp(Skey, "KP2") == 0)) then
  AmpEnv:k = linseg:k(0.5, 0.11, 0.5, 0, 0, 0.055, 0)
  else
  AmpEnv = linseg:k(0.5, 0.055, 0.5, 0, 0, 0.055, 0)
  endif

  // Create the audio signals
  aFreq1:a = oscil:a(1, kFreq1, Sine)
  aFreq2:a = oscil:a(1, kFreq2, Sine)
  aOut:a = (aFreq1 + aFreq2) * AmpEnv

  xout aOut
endop

opcode m_scene_bell_noise(kBleed:k, Bass:k, kBuzz:k, Type:k):a

  // Generate a sine wave
  sine:i = ftgenonce(0, 0, 32768, 10, 1)

  // Initialise audio output signal
  aOut:a init 0

  if (Type == 0) then    // local
  // Set up basic variables from parameters
  BleedVolume:k = 0.05 * kBleed
  BassVolume:k = linlin:k(Bass, 0.1, 0.3)
  BuzzVolume:k = linlin:k(kBuzz, 0.1, 0.22)
  HissVolume:k = linlin:k(kBuzz, 0.03, 0.07)
  BuzzHp:k = linlin:k(kBuzz, 3840, 5760)

  // Trunk bleed
  Bleed1:a = oscil:a(BleedVolume, 1540, sine)
  Bleed2:a = oscil:a(BleedVolume, 1530, sine)

  // L ine buzzing
  BuzzLow:a = buzz(BassVolume, 120, 2, sine)
  BuzzHigh:a = mpulse(BuzzVolume, 1 / 120)

  // Hissing
  ResNoise:a = wguide1(fractalnoise(HissVolume, 0), 120, 3840, 0.7)

  // Combine the signals and apply filtering
  aHighpass:a = butterhp((ResNoise + BuzzHigh + Bleed1 + Bleed2), BuzzHp)
  HighpassBuzz:a = butterhp(BuzzLow, 120)
  Lowpass:a = butterlp(aHighpass, 9000)
  aOut = Lowpass + HighpassBuzz
  else                   // long distance
  kHighpass:k = linlin:k(Bass, 3200, 1600)
  BleedVolume = linlin:k(kBleed, 0.02, 0.1)
  BuzzVolume = linlin:k(kBuzz, 0.05, 0.15)
  BeepVolume:k = linlin:k(kBleed, 0, 0.25)

  // Create noise/hiss
  aNoise:a = fractalnoise(0.25, 1)

  // Bleed of the 2600Hz whistle
  aBleed:a = oscili:a(BleedVolume, 2600, sine)

  // Buzzing derived from the noise
  aBuzz:a = wguide1(aNoise * BuzzVolume, 120, 4000, 0.8)

  // Bleed from other ringing tone(s)
  Gate:k = loopseg(0.2, 0, 0, BeepVolume, 1, BeepVolume, 0, 0, 4, 0)
  Modulator:a = vco2(1, 40, 4, 0.1)
  Beep:a = oscil:a(Modulator * Gate, 420, sine)

  // Filter all signals
  Bandpass:a = zdf_2pole((aNoise + aBuzz + aBleed + Beep), 1600, 3, 2)
  Lowpass = zdf_2pole(Bandpass, 2000, 0.5, 0)
  aOut = zdf_2pole(Lowpass, kHighpass, 0.5, 1)

  endif

  // Output the audio
  xout aOut
endop

opcode m_scene_bell_pd(Digit:k, Quality:k, Style:k):a

  // Calculate values from parameters
  LowpassFreq:k = linlin:k(Quality, 2000, 8000)

  // Set up volume envelope matching the dialed digit
  if (i(Digit) == 0) then
  Length:i = 1
  else
  Length = i(Digit) * 0.1
  endif

  if (Length > p3) then  // not enough time
  xtratim (Length - p3)
  endif

  // Set pulse tone and adjust maximum volume
  if (i(Style) == 0) then
  Shape:i = 2
  Volume:i = 0.53
  else
  Shape = 4
  Volume = 1.3
  endif

  AmpEnv:k = linseg:k(Volume, (Length - 0.001), Volume, 0.001, 0)

  // Set up ftable for the pulse gating and the gate
  iPuls:i = ftgenonce(0, 0, 4096, 7, 1, 511, 1, 1, 0, 3584, 0)
  Gate:k = oscil:k(0.9, 10, iPuls)
  aPuls:a = vco2(Gate * AmpEnv, 60, Shape, 0.05)
  Lowpass:a = butterlp(aPuls, LowpassFreq)
  aOut:a = butterhp(Lowpass, 200)
  xout aOut
endop

opcode m_scene_bell_phone(Input:a, Bandwidth:k, Quality:k):a

  // Create a sine wave
  Sine:i = ftgenonce(0, 0, 32768, 10, 1)

  // Calculate values from parameters
  kHighpass:k = linlin:k(Bandwidth, 2500, 500)
  kLowpass:k = linlin:k(Bandwidth, 500, 4000)
  Volume:k = linlin:k(Bandwidth, 10, 1)
  DipFreq:k = linlin:k(Quality, 1600, 800)
  DipLevel:k = linlin:k(Quality, 0.9, -0.7)
  kDistort:k = linlin:k(Quality, 0.5, 0)

  // Distort the signal
  aDistort:a = distort(Input, kDistort, Sine)

  // Highpass filter the input
  aHighpass:a = zdf_2pole(aDistort * Volume, kHighpass, 1, 1)
  aLowpass:a = zdf_2pole(aHighpass, kLowpass, 1, 0)
  aPeak:a = pareq(aLowpass, DipFreq, DipLevel, 0.4)

  aOut:a = limit:a(aPeak, -1, 1)

  xout aOut
endop

opcode m_scene_bell_tone(Stone:S):a

  // Generate a sine wave
  Sine:i = ftgenonce(0, 0, 32768, 10, 1)

  if (strcmp(Stone, "dial") == 0) then
  Modulator:a = vco2(1, 120, 4, 0.07)
  aOut:a = oscil:a(Modulator, 600, Sine)
  elseif (strcmp(Stone, "ring") == 0) then
  Gate:k = loopseg(1 / 6, 0, 0, 1, 2, 1, 0, 0, 4, 0, 0)
  Modulator = vco2(1, 40, 4, 0.1)
  aOut = oscil:a(Gate * Modulator, 420, Sine)
  elseif (strcmp(Stone, "busy") == 0) then
  Gate = loopseg(1, 0, 0, 1, 0.5, 1, 0, 0, 0.5, 0, 0)
  Modulator = vco2(1, 120, 4, 0.07)
  aOut = oscil:a(Gate * Modulator, 600, Sine)
  elseif (strcmp(Stone, "con") == 0) then
  Gate = linseg:k(1, 0.02, 1, 0, 0)
  aOut = oscili:a(Gate, 2600, Sine)
  elseif (strcmp(Stone, "click") == 0) then
  Gate = linseg:k(0.2, 0.01, 0.2, 0, 0)
  aNoise:a = fractalnoise(Gate, 2)
  aOut = butterlp(aNoise, 1000)
  endif

  // Output
  xout aOut
endop

// Produce a single multifrequency tone, these were used for internal network
// routing purposes
// p4 = iTone, p5 = SoutputChannel
instr Play_MF
  iTone:i = p4
  Schannel:S = strget(p5)

  if iTone == 0 then
  aTone:a = m_scene_bell_mf("0")
  elseif iTone == 1 then
  aTone = m_scene_bell_mf("1")
  elseif iTone == 2 then
  aTone = m_scene_bell_mf("2")
  elseif iTone == 3 then
  aTone = m_scene_bell_mf("3")
  elseif iTone == 4 then
  aTone = m_scene_bell_mf("4")
  elseif iTone == 5 then
  aTone = m_scene_bell_mf("5")
  elseif iTone == 6 then
  aTone = m_scene_bell_mf("6")
  elseif iTone == 7 then
  aTone = m_scene_bell_mf("7")
  elseif iTone == 8 then
  aTone = m_scene_bell_mf("8")
  elseif iTone == 9 then
  aTone = m_scene_bell_mf("9")
  elseif iTone == 10 then
  aTone = m_scene_bell_mf("KP")
  elseif iTone == 11 then
  aTone = m_scene_bell_mf("KP2")
  elseif iTone == 12 then
  aTone = m_scene_bell_mf("ST")
  endif
  chnmix aTone * 0.01, Schannel
endin

// Dial multiple MF tones (see Play_mf for details)
// p4 = iToneLength, p5 = iInterval, p6 = SoutputChannel
instr Dial_mf
  Interval:i = p5
  if p4 >= (Interval * 0.9) then
  Length:i = Interval * 0.9
  else
  Length = p4
  endif
  Schannel:S = strget(p6)

  // Set up random number generator
  kTrigger:k = metro(1 / Interval)
  kRandom:k = randh:k(6.5, 1 / Interval)
  MFIndex:k init 0

  if kTrigger != 0 then
  MFIndex = int(kRandom + 6.5)
  schedulek "Play_MF", 0, Length, MFIndex, Schannel
  endif
endin

// Play a progress tone
// p4 = Stone, p5 = Schannel
instr Play_Tone
  Stone:S init p4
  Schannel:S = strget(p5)
  aTone:a = m_scene_bell_tone(Stone)
  chnmix aTone * 0.4, Schannel
endin

// Dial one digit (with pulse dial)
// p4 = iDigit, p5 = Schannel
instr Play_pd
  Digit:i = p4
  Schannel:S = strget(p5)

  aTone:a = m_scene_bell_pd(Digit, 0.5, 1)
  chnmix aTone * 0.7, Schannel
endin

// Dial a Number based, on an ftable
// p4 = iNumberFt, p5 = Schannel
instr Dial_pd
  NumberFt:i = p4
  Schannel:S = strget(p5)
  Digits:i = ftlen(NumberFt)

  // Dial the number
  Index:i = 0
  while Index < Digits do
  CurDigit:i = tab_i(Index, NumberFt, 0)
  schedule "Play_pd", (Index * 1.1), 1.1, CurDigit, Schannel
  Index += 1
  od
  turnoff
endin

// Play general line noise
// p4 = iType, p5 = Schannel
instr Play_noise
  Type:i = p4
  Schannel:S = strget(p5)

  aTone:a = m_scene_bell_noise(0.5, 0.1, 0.8, Type)
  chnmix aTone * 0.5, Schannel
endin

// Play audiofile
// p4 = SaudioFile, p5 = iVolume, p6 = Schannel
instr PlayFile
  Sfile:S init p4
  Volume:i = p5
  Schannel:S = strget(p6)

  Sound:a = soundin(Sfile)
  chnmix Sound * Volume, Schannel
endin

// Play a channel unprocessed
// p4 = Schannel
instr Play
  Schannel:S init p4

  Sound:a = chnget:a(Schannel)
  chnclear Schannel
  outs Sound * 0.85, Sound * 0.85
endin

// Play a channel through a phone speaker
// p4 = Schannel
instr Play_phone
  Schannel:S init p4

  Sound:a = chnget:a(Schannel)
  chnclear Schannel
  aOut:a = m_scene_bell_phone(Sound, 0.5, 0.5)
  outs aOut * 0.85, aOut * 0.85
endin
</CsInstruments>
<CsScore>
i "Play_phone" 0    -1   "Phone"
i "Play"       0    -1   "Clean"
i "Play_noise" 0    7.4  0          "Phone"
i "Play_Tone"  7.4  .1   "click"    "Phone"
i "Play_noise" 7.5  43.8 1          "Phone"
i "Play_Tone"  0    3    "dial"     "Phone"
i "Dial_pd"    3    .1   1          "Phone"
i "Dial_mf"    7    7    .1         .12     "Phone"
i "Play_Tone"  15.2 .1   "click"    "Phone"
i "Play_Tone"  15.3 12   "ring"     "Phone"
i "Play_Tone"  27.3 .1   "con"      "Phone"
i "PlayFile"   27.4 1.9  "out1.wav" .8      "Phone"
i "PlayFile"   29.3 2.5  "out2.wav" .8      "Clean"
i "PlayFile"   31.8 4.4  "out3.wav" .8      "Phone"
i "PlayFile"   36.2 10.2 "out4.wav" .8      "Clean"
i "PlayFile"   46.4 2.4  "out5.wav" .8      "Phone"
i "PlayFile"   48.8 2.3  "out6.wav" .8      "Clean"
i "Play_Tone"  51.1 .1   "con"      "Phone"
i "Play_Tone"  51.3 8    "busy"     "Phone"
i "Play_noise" 51.3 8    0          "Phone"
e
</CsScore>
</CsoundSynthesizer>
