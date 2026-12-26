<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-eq9.csd: LiveFX 34: Nine-Band Equalizer
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaEqL     init      0
gaEqR     init      0

          instr     LiveFX34
kInputLvl init      1        ; Input level, 0 to 1
aL        diskin2   "drumloop.aif", 1, 0, 1 ; in place of the live input
aR        =         aL
          vincr     gaEqL, aL * kInputLvl
          vincr     gaEqR, aR * kInputLvl
          endin

          instr     EQ       ; after Webman
kDryWetMixKnob init      0.99 ; Dry/wet, 0 to 1
kLowBassCF init      40      ; Low bass: Center, 20 to 50
kLowBassBWKnob init      20  ; Low bass: Width, 20 to 50
kLowBassLvlKnob init      0  ; Low bass: Level, -15 to 15
kMidBassCF init      70      ; Mid bass: Center, 50 to 100
kMidBassBWKnob init      30  ; Mid bass: Width, 50 to 100
kMidBassLvlKnob init      0  ; Mid bass: Level, -15 to 15
kHiBassCF init      150      ; Hi bass: Center, 100 to 250
kHiBassBWKnob init      50   ; Hi bass: Width, 100 to 250
kHiBassLvlKnob init      0   ; Hi bass: Level, -15 to 15
kLowMidCF init      350      ; Low mid: Center, 250 to 500
kLowMidBWKnob init      100  ; Low mid: Width, 250 to 500
kLowMidLvlKnob init      0   ; Low mid: Level, -15 to 15
kMidMidCF init      1000     ; Mid mid: Center, 500 to 2000
kMidMidBWKnob init      300  ; Mid mid: Width, 500 to 2000
kMidMidLvlKnob init      0   ; Mid mid: Level, -15 to 15
kHiMidCF  init      2500     ; Hi mid: Center, 2000 to 4000
kHiMidBWKnob init      500   ; Hi mid: Width, 2000 to 4000
kHiMidLvlKnob init      0    ; Hi mid: Level, -15 to 15
kLowHiCF  init      5000     ; Low hi: Center, 4000 to 6000
kLowHiBWKnob init      1000  ; Low hi: Width, 4000 to 6000
kLowHiLvlKnob init      0    ; Low hi: Level, -15 to 15
kMidHiCF  init      8000     ; Mid hi: Center, 6000 to 10000
kMidHiBWKnob init      2000  ; Mid hi: Width, 6000 to 10000
kMidHiLvlKnob init      0    ; Mid hi: Level, -15 to 15
kHiHiCF   init      15000    ; Hi hi: Center, 10000 to 20000
kHiHiBWKnob init      5000   ; Hi hi: Width, 10000 to 20000
kHiHiLvlKnob init      0     ; Hi hi: Level, -15 to 15

          denorm    gaEqL, gaEqR
gaMixIn   =         (gaEqL + gaEqR) * .5

kLowBassBW =         kLowBassBWKnob
kLowBassFrq =         kLowBassCF
kLowBassLvl =         ampdbfs(kLowBassLvlKnob)
aLowBass  butterbp  gaMixIn*kLowBassLvl, kLowBassFrq, kLowBassBW

kMidBassBW =         kMidBassBWKnob
kMidBassFrq =         kMidBassCF
kMidBassLvl =         ampdbfs(kMidBassLvlKnob)
aMidBass  butterbp  gaMixIn*kMidBassLvl, kMidBassFrq, kMidBassBW

kHiBassBW =         kHiBassBWKnob
kHiBassFrq =         kHiBassCF
kHiBassLvl =         ampdbfs(kHiBassLvlKnob)
aHiBass   butterbp  gaMixIn*kHiBassLvl, kHiBassFrq, kHiBassBW

kLowMidBW =         kLowMidBWKnob
kLowMidFrq =         kLowMidCF
kLowMidLvl =         ampdbfs(kLowMidLvlKnob)
aLowMid   butterbp  gaMixIn*kLowMidLvl, kLowMidFrq, kLowMidBW

kMidMidBW =         kMidMidBWKnob
kMidMidFrq =         kMidMidCF
kMidMidLvl =         ampdbfs(kMidMidLvlKnob)
aMidMid   butterbp  gaMixIn*kMidMidLvl, kMidMidFrq, kMidMidBW

kHiMidBW  =         kHiMidBWKnob
kHiMidFrq =         kHiMidCF
kHiMidLvl =         ampdbfs(kHiMidLvlKnob)
aHiMid    butterbp  gaMixIn*kHiMidLvl, kHiMidFrq, kHiMidBW

kLowHiBW  =         kLowHiBWKnob
kLowHiFrq =         kLowHiCF
kLowHiLvl =         ampdbfs(kLowHiLvlKnob)
aLowHi    butterbp  gaMixIn*kLowHiLvl, kLowHiFrq, kLowHiBW

kMidHiBW  =         kMidHiBWKnob
kMidHiFrq =         kMidHiCF
kMidHiLvl =         ampdbfs(kMidHiLvlKnob)
aMidHi    butterbp  gaMixIn*kMidHiLvl, kMidHiFrq, kMidHiBW

kHiHiBW   =         kHiHiBWKnob
kHiHiFrq  =         kHiHiCF
kHiHiLvl  =         ampdbfs(kHiHiLvlKnob)
aHiHi     butterbp  gaMixIn*kHiMidLvl, kHiMidFrq, kHiMidBW

aEqMix    sum       aLowBass, aMidBass, aHiBass, aLowMid, aMidMid, aHiMid, aLowHi, aMidHi, aHiHi

kDryWetMix =         kDryWetMixKnob

aMixL     ntrpol    gaEqL, aEqMix, kDryWetMix
aMixR     ntrpol    gaEqR, aEqMix, kDryWetMix

          outs      (aMixL*2)*.58, (aMixR*2)*.58

          clear     gaEqL, gaEqR
          endin
</CsInstruments>
<CsScore>
i "LiveFX34" 0 24
i "EQ"       0 24
e
</CsScore>
</CsoundSynthesizer>
