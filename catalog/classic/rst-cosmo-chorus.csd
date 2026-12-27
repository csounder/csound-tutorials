<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-chorus.csd: COSMO: Chorus
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Chorus - 1 in / 1 out

          opcode    Chorus, a, akkO
ain, kFeedback, kDryWet, kMod xin

kFeedback scale     kFeedback, 1, 0.0001
kDryWet   scale     kDryWet, 1, 0

          if (0 == 1) then
Srev      sprintfk  "Chorus feedback: %f", kFeedback

Srev      sprintfk  "Chorus Mix: %f", kDryWet
          endif

kDryWet   init      0.5
kFeedback init      0.5

aWet      init      0.0

aSin      poscil    0.001, 3

aDelay    delayr    5.25                  ; a delayline, with 1 second maximum delay-time is initialised
aWet      deltapi   aSin+kMod+(0.1/2)     ; data at a flexible position is read from the
          delayw    ain+(aWet*kFeedback)  ; the "g.a.Bus" is written to the delayline, - to get a feedbackdelay, the delaysignal (aWet) is also added, but scaled by kFeedback

aOut      ntrpol    ain, aWet, kDryWet

          xout      aOut
          endop

; Chorus - 1 in / 2 out

          opcode    Chorus, aa, akk
ain, kFeedback, kDryWet xin

aOutL     Chorus    ain, kFeedback, kDryWet, 0
aOutR     Chorus    ain, kFeedback, kDryWet, 0.02

          xout      aOutL, aOutR
          endop

; Chorus - 2 in / 2 out

          opcode    Chorus, aa, aakk
ainL, ainR, kFeedback, kDryWet xin

aOutL     Chorus    ainL, kFeedback, kDryWet, 0
aOutR     Chorus    ainR, kFeedback, kDryWet, 0.02

          xout      aOutL, aOutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1    ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                   ; Mix, 0 to 1

; Use analog input 0 to control Feed
kFeed     init      0.5                   ; Feed, 0 to 1

; All arguments are normalized (0-1)

; Chorus Arguments: Feedback, Dry/wet mix
; Chorus Defaults:  0.4, 0.5

aL, aR    Chorus    aL, aR, kFeed, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
