<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-wobble-bass-modern.csd: Wobble Bass Through Fourteen Filters
// Unknown author. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

gOut@global:a init 0
gSpb@global:i = 0.45

// Filter types

opcode MultiFilter(ain:a, cfq:k, res:k, iType:i):a

  kType:k init iType
  if kType == 1 then
  aout:a = moogladder(ain, cfq, res)
  elseif kType == 2 then
  aout = moogvcf(ain, cfq, res)
  elseif kType == 3 then
  aout = lpf18(ain, cfq, res, 0.5)
  elseif kType == 4 then
  aout = bqrez(ain, cfq, 99 * res + 1)
  elseif kType == 5 then
  aout = clfilt(ain, cfq, 0, 2)
  elseif kType == 6 then
  aout = butterlp(ain, cfq)
  elseif kType == 7 then
  aout = lowres(ain, cfq, res)
  elseif kType == 8 then
  aout = rezzy(ain, cfq, res)
  elseif kType == 9 then
  aout, high:a, band:a svfilter ain, cfq, (499 / 10) * res + 1 // reScales to make it musical
  elseif kType == 10 then
  aout = vlowres(ain, cfq, res, 2, 0)
  elseif kType == 11 then
  ahp:a, aout, abp:a, abr:a statevar ain, cfq, res
  elseif kType == 12 then
  aout = mvclpf1(ain, cfq, res)
  elseif kType == 13 then
  aout = mvclpf2(ain, cfq, res)
  elseif kType == 14 then
  aout = mvclpf3(ain, cfq, res)
  else
  aout = 0
  endif
  xout aout
endop

opcode Wave(cps:k):a

  sqr:a = vco2(1, cps * 0.495, 10)                        // square
  saw:a = vco2(1, cps * 1.005, 0)                         // wave
  xout 0.5 * (sqr + saw)
endop

opcode Filter(ain:a, FilterType:i, Coeff:i, Cps:i):a

  Division:i = 1 / (Coeff * gSpb)
  kLfo:k = loopseg(Division, 0, 0, 0, 0.5, 1, 0.5, 0, 0)
  Base:i = Cps
  Mod:i = Base * 9

  cfq:k = Base + Mod * kLfo
  res:k init 0.6

  aout:a = MultiFilter(ain, cfq, res, FilterType)
  aout = balance(aout, ain)

  xout aout
endop

opcode Reverb(dryL:a, dryR:a, feedback:i, mix:i):(a, a)
  wetL:a, wetR:a reverbsc dryL, dryR, feedback, 10000

  outL:a = (1 - mix) * dryL + mix * wetL
  outR:a = (1 - mix) * dryR + mix * wetR

  xout outL, outR
endop

// bass instrument, gets triggered each time a note is pressed
instr 1
  Coeff:i = 0.5                                           // coeffSlider, 0.01 to 2
  Cps:i = cpsmidinn(p4)
  FilterType:i = 1                                        // filerTypeCombo, 1 to 14: MOOG_LADDER | MOOG_VCF | LPF18 | BQREZ | CLFILT | BUTTERLP | LOWRES | REZZY | SVFILTER | VLOWRES | STATEVAR | MVCLPF1 | MVCLPF2 | MVCLPF3

  aWave:a = Wave(Cps)
  aOut:a = Filter(aWave, FilterType, Coeff, Cps)

  Env:a = madsr:a(0.01, 0, 1, 0.01)

  gOut = (gOut + aOut) * Env

endin

instr Main
  Volume:i = 0.5
  ReverbFeedback:i = 0.3
  MixLevel:i = p4

  outL:a, outR:a Reverb gOut, gOut, ReverbFeedback, MixLevel
  outs ((Volume * outL)) * 0.6, ((Volume * outR)) * 0.6

  gOut = 0
endin
</CsInstruments>
<CsScore>
i "Main" 0 14 0.35
// the fourth parameter is a reverb mix level
// i "PlayAll" 0 0 0.35

// uncomment to save output to wav files
// i "DumpAll" 0 0 0.35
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
</CsScore>
</CsoundSynthesizer>
