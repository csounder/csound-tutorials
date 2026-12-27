<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-wobble.csd: COSMO: Wobble
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Wobble - 1 in / 1 out

          opcode    Wobble, a, akk

ain, kFreq, kDryWet xin

kFreq     expcurve  kFreq, 30
kFreq     scale     kFreq, 20, 0.3
kDryWet   scale     kDryWet, 1, 0

          if (0 == 1) then
Srev      sprintfk  "Wobble Freq: %fHz", kFreq

Srev      sprintfk  "Wobble Mix: %f", kDryWet
          endif

kFreq     port      kFreq, 0.1

aMod      lfo       2000, kFreq, 0

aFiltered moogvcf   ain, 2300 + aMod, 0.7

aFiltered *=        2.5

aOut      ntrpol    ain, aFiltered, kDryWet

          xout      aOut

          endop

; Wobble - 1 in / 2 out

          opcode    Wobble, aa, akk

ain, kFreq, kDryWet xin

aOutL     Wobble    ain, kFreq, kDryWet
aOutR     Wobble    ain, kFreq, kDryWet

          xout      aOutL, aOutR

          endop

; Wobble - 2 in / 2 out

          opcode    Wobble, aa, aakk

ainL, ainR, kFreq, kDryWet xin

aOutL     Wobble    ainL, kFreq, kDryWet
aOutR     Wobble    ainR, kFreq, kDryWet

          xout      aOutL, aOutR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

; Use analog input 0 to control WobbleMix
kWobbleMix init      0.6                ; Wobble mix, 0 to 1

; Use analog input 1 to control WobbleFreq
kWobbleFreq init      0.5               ; Wobble frequency, 0 to 1

; All arguments are normalized (0-1)

; Wobble Arguments: Frequency, Dry/wet mix
aL, aR    Wobble    aL, aR, kWobbleFreq, kWobbleMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
