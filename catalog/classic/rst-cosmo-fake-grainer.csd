<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-fake-grainer.csd: COSMO: Fake Grainer
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; FakeGrainer - 1 in / 1 out

          opcode    FakeGrainer, a, ak

ain, kDryWet xin

kDryWet   init      1

kDryWet   scale     kDryWet, 1, 0

          if (0 == 1) then
Smix      sprintfk  "FakeGrain Mix: %f", kDryWet
          endif

aMod      lfo       1, 35, 3
aMod      butlp     aMod, 300

aGrain    =         ain * aMod

aOut      ntrpol    ain, aGrain, kDryWet

          xout      aOut
          endop

; FakeGrainer - 1 in / 2 out

          opcode    FakeGrainer, aa, ak

ain, kDryWet xin

aOutL     FakeGrainer ain, kDryWet
aOutR     FakeGrainer ain, kDryWet

          xout      aOutL, aOutR

          endop

; FakeGrainer - 2 in / 2 out

          opcode    FakeGrainer, aa, aak

ainL, ainR, kDryWet xin

aOutL     FakeGrainer ainL, kDryWet
aOutR     FakeGrainer ainR, kDryWet

          xout      aOutL, aOutR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                 ; Mix, 0 to 1

; All arguments are normalized (0-1)

; FakeGrainer Arguments: Dry/wet mix
; FakeGrainer Defaults:  1.0

aL, aR    FakeGrainer aL, aR, kMix

          outs      aL*.84, aR*.84

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
