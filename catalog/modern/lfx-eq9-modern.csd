<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lfx-eq9-modern.csd: LiveFX 34: Nine-Band Equalizer
// Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gEqL@global:a init 0
gEqR@global:a init 0

instr LiveFX34
  InputLvl:k init 1        // Input level, 0 to 1
  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // in place of the live input
  aR:a = aL
  vincr gEqL, aL * InputLvl
  vincr gEqR, aR * InputLvl
endin

instr EQ                   // after Webman
  DryWetMixKnob:k init 0.99 // Dry/wet, 0 to 1
  LowBassCF:k init 40      // Low bass: Center, 20 to 50
  LowBassBWKnob:k init 20  // Low bass: Width, 20 to 50
  LowBassLvlKnob:k init 0  // Low bass: Level, -15 to 15
  MidBassCF:k init 70      // Mid bass: Center, 50 to 100
  MidBassBWKnob:k init 30  // Mid bass: Width, 50 to 100
  MidBassLvlKnob:k init 0  // Mid bass: Level, -15 to 15
  HiBassCF:k init 150      // Hi bass: Center, 100 to 250
  HiBassBWKnob:k init 50   // Hi bass: Width, 100 to 250
  HiBassLvlKnob:k init 0   // Hi bass: Level, -15 to 15
  LowMidCF:k init 350      // Low mid: Center, 250 to 500
  LowMidBWKnob:k init 100  // Low mid: Width, 250 to 500
  LowMidLvlKnob:k init 0   // Low mid: Level, -15 to 15
  MidMidCF:k init 1000     // Mid mid: Center, 500 to 2000
  MidMidBWKnob:k init 300  // Mid mid: Width, 500 to 2000
  MidMidLvlKnob:k init 0   // Mid mid: Level, -15 to 15
  HiMidCF:k init 2500      // Hi mid: Center, 2000 to 4000
  HiMidBWKnob:k init 500   // Hi mid: Width, 2000 to 4000
  HiMidLvlKnob:k init 0    // Hi mid: Level, -15 to 15
  LowHiCF:k init 5000      // Low hi: Center, 4000 to 6000
  LowHiBWKnob:k init 1000  // Low hi: Width, 4000 to 6000
  LowHiLvlKnob:k init 0    // Low hi: Level, -15 to 15
  MidHiCF:k init 8000      // Mid hi: Center, 6000 to 10000
  MidHiBWKnob:k init 2000  // Mid hi: Width, 6000 to 10000
  MidHiLvlKnob:k init 0    // Mid hi: Level, -15 to 15
  HiHiCF:k init 15000      // Hi hi: Center, 10000 to 20000
  HiHiBWKnob:k init 5000   // Hi hi: Width, 10000 to 20000
  HiHiLvlKnob:k init 0     // Hi hi: Level, -15 to 15

  denorm gEqL, gEqR
  gMixIn@global:a = (gEqL + gEqR) * 0.5

  LowBassBW:k = LowBassBWKnob
  LowBassFrq:k = LowBassCF
  LowBassLvl:k = ampdbfs(LowBassLvlKnob)
  LowBass:a = butterbp(gMixIn * LowBassLvl, LowBassFrq, LowBassBW)

  MidBassBW:k = MidBassBWKnob
  MidBassFrq:k = MidBassCF
  MidBassLvl:k = ampdbfs(MidBassLvlKnob)
  MidBass:a = butterbp(gMixIn * MidBassLvl, MidBassFrq, MidBassBW)

  HiBassBW:k = HiBassBWKnob
  HiBassFrq:k = HiBassCF
  HiBassLvl:k = ampdbfs(HiBassLvlKnob)
  HiBass:a = butterbp(gMixIn * HiBassLvl, HiBassFrq, HiBassBW)

  LowMidBW:k = LowMidBWKnob
  LowMidFrq:k = LowMidCF
  LowMidLvl:k = ampdbfs(LowMidLvlKnob)
  LowMid:a = butterbp(gMixIn * LowMidLvl, LowMidFrq, LowMidBW)

  MidMidBW:k = MidMidBWKnob
  MidMidFrq:k = MidMidCF
  MidMidLvl:k = ampdbfs(MidMidLvlKnob)
  MidMid:a = butterbp(gMixIn * MidMidLvl, MidMidFrq, MidMidBW)

  HiMidBW:k = HiMidBWKnob
  HiMidFrq:k = HiMidCF
  HiMidLvl:k = ampdbfs(HiMidLvlKnob)
  HiMid:a = butterbp(gMixIn * HiMidLvl, HiMidFrq, HiMidBW)

  LowHiBW:k = LowHiBWKnob
  LowHiFrq:k = LowHiCF
  LowHiLvl:k = ampdbfs(LowHiLvlKnob)
  LowHi:a = butterbp(gMixIn * LowHiLvl, LowHiFrq, LowHiBW)

  MidHiBW:k = MidHiBWKnob
  MidHiFrq:k = MidHiCF
  MidHiLvl:k = ampdbfs(MidHiLvlKnob)
  MidHi:a = butterbp(gMixIn * MidHiLvl, MidHiFrq, MidHiBW)

  HiHiBW:k = HiHiBWKnob
  HiHiFrq:k = HiHiCF
  HiHiLvl:k = ampdbfs(HiHiLvlKnob)
  HiHi:a = butterbp(gMixIn * HiMidLvl, HiMidFrq, HiMidBW)

  EqMix:a = sum:a(LowBass, MidBass, HiBass, LowMid, MidMid, HiMid, LowHi, MidHi, HiHi)

  DryWetMix:k = DryWetMixKnob

  MixL:a = ntrpol:a(gEqL, EqMix, DryWetMix)
  MixR:a = ntrpol:a(gEqR, EqMix, DryWetMix)

  outs (MixL * 2) * 0.58, (MixR * 2) * 0.58

  clear gEqL, gEqR
endin
</CsInstruments>
<CsScore>
i "LiveFX34" 0 24
i "EQ"       0 24
e
</CsScore>
</CsoundSynthesizer>
