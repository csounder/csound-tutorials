<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-crossed-delays-modern.csd: Two Delays That Feed Each Other
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gkDivs@global:k[] = fillarray:k(1, 2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 96, 128)

opcode FreqShifterSimple(sig:a, fshift:k, ifn:i):a // simple frequency shifter
  // read in input arguments
  areal:a, aimag:a hilbert sig  // hilbert opcode outputs two phase shifted signals, each 90 out of phase with each other
  asin:a = oscili:a(1, fshift, ifn, 0)
  acos:a = oscili:a(1, fshift, ifn, 0.25)
  // ring modulate each signal using the quadrature oscillators as modulators
  mod1:a = areal * acos
  mod2:a = aimag * asin
  // upshifting output
  res:a = (mod1 - mod2)         // mix outputs (inverted with respect to each other)
  xout res                      // send audio back to caller instrument
endop

gsine@global:i = ftgen(0, 0, 131072, 10, 1)

instr 1
  // aSig  diskin2 "808loopMono.wav",1,0,1
  // ilen  filelen "808loopMono.wav"
  // klen  init ilen

  bpm:k = chnget:k("HOST_BPM")
  ClockSource:k init 1          // Delays: Clock source, 1 to 2: Cabbage | Host

  if ClockSource == 1 then      // if internal clock source has been chosen...
  ktempo:k = 60                 // Delays: Tempo, 20 to 500
  else
  ktempo = chnget:k("bpm")      // tempo taken from host BPM
  ktempo = limit:k(ktempo, 20, 500) // limit range of possible tempo values. i.e. a tempo of zero would result in a delay time of infinity.
  endif

  aL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  aR:a = aL
  len:k = 60 * 2 / ktempo

  Mix:k init 0.5                // Delays: Mix, 0 to 1
  Feedback:k init 0.5           // Delays: Feedback, 0 to 3
  ModOnOff:k init 1             // Modulation: On
  Freq1:k init 200              // Modulation: Frequency 1, -6000 to 6000
  Freq2:k init 333              // Modulation: Frequency 2, -6000 to 6000
  Div1:k init 4                 // Delays: Subdivision 1, 1 to 14: 1/1 | 1/2 | 1/3 | 1/4 | 1/6 | 1/8 | 1/12 | 1/16 | 1/24 | 1/32 | 1/48 | 1/64 | 1/96 | 1/128
  Div2:k init 3                 // Delays: Subdivision 2, 1 to 14: 1/1 | 1/2 | 1/3 | 1/4 | 1/6 | 1/8 | 1/12 | 1/16 | 1/24 | 1/32 | 1/48 | 1/64 | 1/96 | 1/128
  ModType:k init 2              // Modulation: Type, 1 to 2: Ring Mod. | Freq.Shift

  Tap1:a, Tap2:a init 0

  Buf:a delayr 60 * 2 / 20
  Tap1 = deltapi(len / gkDivs[Div1])
  Mod1:a = poscil:a(1, Freq1)
  if ModOnOff == 1 then
  if ModType == 1 then
  Tap1 *= Mod1
  else
  Tap1 = FreqShifterSimple(Tap1, Freq1, gsine)
  endif
  endif
  delayw aL + (Tap2 * Feedback)

  Buf delayr 60 * 2 / 20
  Tap2 = deltapi(len / gkDivs[Div2])
  Mod2:a = poscil:a(1, Freq2)
  if ModOnOff == 1 then
  if ModType == 1 then
  Tap2 *= Mod2
  else
  Tap2 = FreqShifterSimple(Tap2, Freq2, gsine)
  endif
  endif
  delayw aR + (Tap1 * Feedback)

  if Feedback > 1 then
  Tap1 = clip(Tap1, 0, 0dbfs, 0dbfs)
  Tap2 = clip(Tap2, 0, 0dbfs, 0dbfs)
  endif

  Pan1:k init 0                 // Output: Pan 1, 0 to 1
  kPan2:k init 1                // Output: Pan 2, 0 to 1
  Level:k init 1                // Output: Level, 0 to 1

  MixL:a = ntrpol:a(aL, Tap1 * (1 - Pan1) + Tap2 * (1 - kPan2), Mix)
  MixR:a = ntrpol:a(aR, Tap1 * Pan1 + Tap2 * kPan2, Mix)
  outs MixL * Level, MixR * Level
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
