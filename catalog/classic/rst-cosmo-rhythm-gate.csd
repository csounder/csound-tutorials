<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-rhythm-gate.csd: COSMO: Hack
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Hack - 1 in / 1 out

          opcode    Hack, a, akk

ain, kFreq, kDryWet xin

kFreq     expcurve  kFreq, 30
kFreq     scale     kFreq, 45, 0.5

kDryWet   scale     kDryWet, 1, 0

          if (0 == 1) then
Srev      sprintfk  "Hack freq: %fHz", kFreq

Srev      sprintfk  "Hack Mix: %f", kDryWet
          endif

kFreq     port      kFreq, 0.1

aMod      lfo       1, kFreq, 3
aMod      butlp     aMod, 300

aHack     =         ain * (aMod)

aOut      ntrpol    ain, aHack, kDryWet

          xout      aOut

          endop

; Hack - 1 in / 2 out

          opcode    Hack, aa, akk

ain, kFreq, kDryWet xin

aOutL     Hack      ain, kFreq, kDryWet
aOutR     Hack      ain, kFreq, kDryWet

          xout      aOutL, aOutR

          endop

; Hack - 2 in / 2 out

          opcode    Hack, aa, aakk

ainL, ainR, kFreq, kDryWet xin

aOutL     Hack      ainL, kFreq, kDryWet
aOutR     Hack      ainR, kFreq, kDryWet

          xout      aOutL, aOutR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                 ; Mix, 0 to 1

; Use analog input 1 to control Freq
kFreq     init      0.5                 ; Frequency, 0 to 1

; All arguments are normalized (0-1)

; Hack Arguments: Frequency, Dry/wet mix
; Hack Defaults:  0.3, 0.5

aL, aR    Hack      aL, aR, kFreq, kMix

          outs      aL*.85, aR*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
