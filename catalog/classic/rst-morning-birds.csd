<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-morning-birds.csd: Birds in the Morning
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gaReverb  init      0

; Sparse morning chorus with songbirds
          instr     1
; Complex songbird phrase
kRate1    =         0.5 + rnd(0.4)
kTrig1    metro     kRate1
          if kTrig1 == 1 then
iNotes    =         int(4 + rnd(6))
          event     "i", 10, 0, iNotes * 0.12, rnd(1), iNotes
          endif

; Distant simple calls
kRate2    =         1.2 + rnd(0.8)
kTrig2    metro     kRate2
          if kTrig2 == 1 then
          event     "i", 11, 0, 0.2 + rnd(0.15), rnd(1), 2800 + rnd(1200)
          endif
          endin

; Melodic phrase
          instr     10
iPan      =         p4
iNumNotes =         p5

iNoteDur  =         0.1
iGapDur   =         0.02
iTotalCycle =         iNoteDur + iGapDur

kPhase    phasor    1/iTotalCycle
kGate     =         (kPhase < (iNoteDur/iTotalCycle) ? 1 : 0)

iBaseFreq =         2500 + rnd(1000)
kNoteNum  =         floor(timeinsts() / iTotalCycle)
kFreq     =         iBaseFreq * (1 + (kNoteNum % 5) * 0.15)

kEnv      linseg    0, 0.01, 0.15, p3-0.05, 0.12, 0.04, 0

aSig      oscili    kEnv * kGate, kFreq
aNoise    rand      0.02
aFilt     butterbp  aSig + aNoise, kFreq, 500

gaReverb  =         gaReverb + aFilt * 0.3

aL, aR    pan2      aFilt, iPan
          outs      aL*3.2, aR*3.2
          endin

; Simple call
          instr     11
iPan      =         p4
iFreq     =         p5

kEnv      expseg    0.0001, 0.02, 0.12, p3-0.06, 0.08, 0.04, 0.0001
aSig      oscili    kEnv, iFreq

gaReverb  =         gaReverb + aSig * 0.25

aL, aR    pan2      aSig, iPan
          outs      aL*3.2, aR*3.2
          endin

          instr     99
aL, aR    reverbsc  gaReverb, gaReverb, 0.85, 8000
          outs      (aL*0.5)*3.2, (aR*0.5)*3.2
          clear     gaReverb
          endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
