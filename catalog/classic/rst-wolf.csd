<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-wolf.csd: A Ghost Wails
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Wolf howling
          instr     1
; Very sparse wolf calls
kRate     =         0.15 + rnd(0.1)
kTrig     metro     kRate

          if kTrig == 1 then
          event     "i", 2, rnd(1), 2 + rnd(2), rnd(1)
          endif
          endin

; Wolf howl
          instr     2
iPan      =         p4

; Rising and falling howl
iBaseFreq =         250 + rnd(100)
kFreq     linseg    iBaseFreq, p3*0.3, iBaseFreq*1.6, p3*0.5, iBaseFreq*1.4, p3*0.2, iBaseFreq*0.9

; Vibrato
kVib      lfo       8, 5 + rnd(2)
kFreqMod  =         kFreq + kVib

kEnv      linseg    0, 0.2, 0.12, p3-0.6, 0.15, 0.4, 0

aOsc1     oscili    kEnv, kFreqMod
aOsc2     oscili    kEnv*0.5, kFreqMod*2.01
aNoise    rand      0.02

aMix      =         aOsc1 + aOsc2 + aNoise
aFilt     butterbp  aMix, kFreqMod, 300

gaReverb  =         gaReverb + aFilt * 0.5

aL, aR    pan2      aFilt, iPan
          outs      aL*2.6, aR*2.6
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.92, 9000
          outs      (aL*0.65)*2.6, (aR*0.65)*2.6
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 16.5
e
</CsScore>
</CsoundSynthesizer>
