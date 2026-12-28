<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-drc-grain-cloud.csd: Dr.C: Granular Cloud
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; Granular cloud: each held note is a swarm of tiny grains cut from a
; synthesized source waveform, with random pitch scatter and stereo spread.

; source waveform: bright additive saw-like cycle (1/n partials)
giSrc     ftgen     1, 0, 8192, 10, 1, 0.5, 0.33, 0.25, 0.2, 0.17, 0.14, 0.125, 0.11, 0.1, 0.09, 0.083
; grain window: Hanning
giWin     ftgen     2, 0, 8192, 20, 2, 1

gaDryL    init      0
gaDryR    init      0
gaRvbL    init      0
gaRvbR    init      0

; default parameter values (a live version drives these from controls)
gkDensity init      45    ; grains per second (total per voice)
gkSize    init      0.12  ; grain duration, seconds
gkScatter init      18    ; random pitch scatter, cents
gkSpread  init      0.8   ; stereo spread 0..1
gkTone    init      3500  ; lowpass cutoff, Hz
gkRvbSend init      0.7
gkDecay   init      0.9
gkLevel   init      0.5
giAttack  =         4
giRelease =         8

; Cloud voice: p4 = Hz, p5 = amp
          instr     1
iFreq     =         p4
iAmp      =         p5
iSeedA    random    0.1, 0.9
iSeedB    random    0.1, 0.9

kEnv      =         linsegr(0, giAttack, 1, giRelease, 0)

; slow wandering so the cloud never sits still
kWander   =         jspline(1, 0.05, 0.2)
kDens     =         limit(gkDensity * (1 + 0.15 * kWander), 2, 220)
kDur      =         limit(gkSize * (1 - 0.12 * kWander), 0.01, 0.6)

; pitch scatter: cents -> maximum random deviation in Hz
kFmd      =         iFreq * (pow(2, gkScatter / 1200) - 1)

; keep loudness steady as grains overlap more
kNorm     =         1 / sqrt(max(kDens * kDur, 1))

; two grain streams panned apart by Spread
aG1       =         grain3(iFreq, 0, kFmd, 0.5, kDur, kDens * 0.5, 100, giSrc, giWin, 0, 0, iSeedA)
aG2       =         grain3(iFreq, 0, kFmd, 0.5, kDur, kDens * 0.5, 100, giSrc, giWin, 0, 0, iSeedB)

aG1       =         butterlp(butterlp(aG1, gkTone), gkTone)
aG2       =         butterlp(butterlp(aG2, gkTone), gkTone)

kPanMov   =         jspline(0.12, 0.05, 0.2)
kPan1     =         limit(0.5 - 0.5 * gkSpread + kPanMov * gkSpread, 0, 1)
kPan2     =         limit(0.5 + 0.5 * gkSpread - kPanMov * gkSpread, 0, 1)

aL1, aR1  pan2      aG1, kPan1
aL2, aR2  pan2      aG2, kPan2

aL        =         (aL1 + aL2) * kNorm * kEnv * iAmp
aR        =         (aR1 + aR2) * kNorm * kEnv * iAmp

gaDryL    +=        aL
gaDryR    +=        aR
gaRvbL    +=        aL * gkRvbSend
gaRvbR    +=        aR * gkRvbSend
          endin

; Master: reverb + soft clip
          instr     99
aRvL, aRvR reverbsc  gaRvbL, gaRvbR, gkDecay, 6000
aOutL     =         tanh((gaDryL + aRvL * 0.8) * gkLevel * 1.5)
aOutR     =         tanh((gaDryR + aRvR * 0.8) * gkLevel * 1.5)
          outs      aOutL, aOutR
          clear     gaDryL, gaDryR, gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i 99 0 34

; D minor 9 cloud, staggered entrances (upper register)
i 1 0 20 146.83 0.30
i 1 2 18 220.00 0.26
i 1 4 16 349.23 0.22
i 1 6 14 523.25 0.18
i 1 8 12 659.25 0.15
e
</CsScore>
</CsoundSynthesizer>
