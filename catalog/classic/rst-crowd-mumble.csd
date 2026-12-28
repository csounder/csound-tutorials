<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-crowd-mumble.csd: Voices in the Next Room
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Distant mumbling - indistinct background voices
          instr     1
; Continuous low-level voice texture
aNoise    rand      0.12

; Slow evolving formants
kFormMod1 lfo       1, 0.5
kFormMod2 lfo       1, 0.9

aForm1    butterbp  aNoise, 400 + kFormMod1*100, 180
aForm2    butterbp  aNoise, 900 + kFormMod2*200, 350
aLow      tone      aNoise, 300

aBase     =         (aForm1 + aForm2 * 0.6 + aLow * 0.5) * 0.25

; Occasional mumbled syllables
kSyllableRate =         2 + rnd(1.5)
kTrig     metro     kSyllableRate
          if kTrig == 1 then
          event     "i", 2, 0, 0.15 + rnd(0.25), rnd(1)
          endif

gaReverb  =         gaReverb + aBase * 0.3

          outs      aBase*16, aBase*16
          endin

; Mumbled syllable
          instr     2
iPan      =         p4

; Low unclear pitch
iPitch    =         100 + rnd(120)
kPitchMod lfo       15, 8

kEnv      expseg    0.0001, 0.03, 0.1, p3-0.08, 0.06, 0.05, 0.0001

aOsc      oscili    kEnv, iPitch + kPitchMod
aNoise    rand      0.06

aMix      =         aOsc + aNoise

; Muffled formants
aForm1    butterbp  aMix, 500 + rnd(150), 200
aForm2    butterbp  aMix, 1100 + rnd(300), 400
aLow      tone      aMix, 350

aMumble   =         (aForm1 + aForm2 * 0.5 + aLow * 0.7) * 0.6

gaReverb  =         gaReverb + aMumble * 0.35

aL, aR    pan2      aMumble, iPan
          outs      aL*16, aR*16
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.8, 5000
          outs      (aL*0.5)*16, (aR*0.5)*16
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
