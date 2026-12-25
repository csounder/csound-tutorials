<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-harmonizer.csd: LiveFX 15: Spectral Harmonizer
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaPVSharmonL init      0
gaPVSharmonR init      0

          instr     LiveFX1
kInputGainKnob init      1               ; Input gain, 0 to 1
kHarmonLvl init      0.99                ; Harmonizer, 0 to 1
aL        diskin2   "sing.wav", 1, 0, 1  ; in place of the live input
aR        =         aL

kInputGain =         kInputGainKnob

aL        =         aL * kInputGain
aR        =         aR * kInputGain

          vincr     gaPVSharmonL, aL*kHarmonLvl
          vincr     gaPVSharmonR, aR*kHarmonLvl
          endin

          instr     PVSharmon            ; from Heintz
kDryWetKnob init      0.76               ; Dry/wet, 0 to 1
kNote1    init      1.1                  ; Note 1, 0.5 to 2
kNote2    init      0.9                  ; Note 2, 0.5 to 2
          denorm    gaPVSharmonL, gaPVSharmonR

aIn       =         (gaPVSharmonL+gaPVSharmonR) * .5

iFFTsize  =         256
iOverlap  =         iFFTsize / 4
iWinSize  =         iFFTsize
iWinType  =         1                    ; von-Hann window

fInput    pvsanal   aIn, iFFTsize, iOverlap, iWinSize, iWinType

fTransp1  pvscale   fInput, kNote1       ; cent(-300)
fTransp2  pvscale   fInput, kNote2       ; cent(300)

aOut1     pvsynth   fTransp1
aOut2     pvsynth   fTransp2

aL        =         aOut1
aR        =         aOut2

kDryWet   =         kDryWetKnob

amixL     ntrpol    aIn, aL, kDryWet
amixR     ntrpol    aIn, aR, kDryWet

          outs      amixL, amixR

          clear     gaPVSharmonL, gaPVSharmonR

          endin
</CsInstruments>
<CsScore>
i "LiveFX1"   0 24
i "PVSharmon" 0 24
e
</CsScore>
</CsoundSynthesizer>
