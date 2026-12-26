<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-tremolo.csd: COSMO: Tremolo
; Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Tremolo - 1 in / 1 out

          opcode    Tremolo, a, akkkO
ain, kFreq, kDepth, kDryWet, kStereoMode xin

kFreq     init      0.5
kDepth    init      1

kFreq     expcurve  kFreq, 30
kFreq     scale     kFreq, 15, 0.001

          if 0 == 1 then
Sfreq     sprintfk  "Tremolo freq: %fHz", kFreq

Sdepth    sprintfk  "Tremolo depth: %f", kDepth
          endif

kFreq     port      kFreq, 0.1
aFreq     interp    kFreq

aMod      oscil     kDepth, aFreq

          if kStereoMode == 0 then
aCar      oscil     0.45, 4.21*aMod
          else
aCar      oscil     0.5, 4.7*aMod*0.98
          endif

aTremolo  =         ain * aCar
aOut      ntrpol    ain, aTremolo, kDryWet

          xout      aOut

          endop

; Tremolo - 1 in / 2 out

          opcode    Tremolo, aa, akkkO
ain, kFreq, kDepth, kDryWet, kStereoMode xin

aL        Tremolo   ain, kFreq, kDepth, kDryWet, 0
aR        Tremolo   ain, kFreq, kDepth, kDryWet, kStereoMode

          xout      aL, aR

          endop

; Tremolo - 2 in / 2 out

          opcode    Tremolo, aa, aakkkO
ainL, ainR, kFreq, kDepth, kDryWet, kStereoMode xin

aL        Tremolo   ainL, kFreq, kDepth, kDryWet, 0
aR        Tremolo   ainR, kFreq, kDepth, kDryWet, kStereoMode

          xout      aL, aR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                 ; Mix, 0 to 1

; Use analog input 1 to control Freq
kFreq     init      0.5                 ; Frequency, 0 to 1

; Use analog input 2 to control Depth
kDepth    init      0.5                 ; Depth, 0 to 1

; All arguments are normalized (0-1)

; Tremelo Arguments: Frequency, Depth, Dry/wet mix [, StereoMode]
; Tremelo Defaults:  0.8, 1, 0.5

aL, aR    Tremolo   aL, aR, kFreq, kDepth, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
