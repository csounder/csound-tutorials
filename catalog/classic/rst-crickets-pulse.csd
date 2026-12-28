<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-crickets-pulse.csd: Crickets
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gkNextChirp init      0

          instr     1
; Multiple independent cricket voices
          if gkNextChirp <= 0 then
iDur      =         0.2 + rnd(0.3)
iPan      =         rnd(1)
iFreq     =         3500 + rnd(2000)
iPulseRate =         50 + rnd(30)
          event     "i", 2, 0, iDur, iPan, iFreq, iPulseRate
gkNextChirp =         0.3 + rnd(0.7)
          endif
gkNextChirp =         gkNextChirp - (ksmps/sr)

; Second voice offset
kTrig2    metro     2 + rnd(1.5)
          if kTrig2 == 1 then
          event     "i", 2, 0, 0.15 + rnd(0.25), rnd(1), 4000 + rnd(1500), 60 + rnd(25)
          endif
          endin

          instr     2
iPan      =         p4
iFreq     =         p5
iPulseRate =         p6

aNoise    rand      0.3

; Pulse train within chirp
kPulse    lfo       1, iPulseRate
kPulse    =         (kPulse > 0.3 ? 1 : 0)

; Overall chirp envelope
kEnv      expseg    0.0001, 0.01, 1, p3-0.05, 0.8, 0.04, 0.0001

; Slight frequency drift
kFreqDrift =         iFreq + lfo(100, 3 + rnd(2))

aChirp    butterbp  aNoise, kFreqDrift, 1200
aChirp    =         aChirp * kPulse * kEnv * 0.4

aL, aR    pan2      aChirp, iPan
          outs      aL*12, aR*12
          endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
