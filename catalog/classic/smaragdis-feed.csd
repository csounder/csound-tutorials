<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-feed.csd: All-Pass Filter from Its Parts
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; I think that's page 231.
; Note how neat the orcestra is.
; Maybe you won't learn to do feedback.
; But learn to make tidy orc files!
; ftable 1 is the original sound
; Use a speech segment it sounds best!
; (Don't use a sine wave, you won't the allpass!)

          instr     1
idelay    =         .05
igain     =         .7
a2        init      0

a1        oscil     1.65, 1000, 1         ; THIS IS THE INPUT
a1        =         a1 + a2 * igain       ; THIS IS THE (+) AFTER THE INPUT AND THE (*<-g) BEFORE THAT
a2        delay     a1, idelay            ; THIS IS THE DELAY
          outall    a1 * ( - igain) + a2  ; THIS IS THE (*<-(-g)) AND (+) BEFORE OUTPUT
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 1 "hamlet.aif" 0.01 1 1

i 1 0 2
</CsScore>
</CsoundSynthesizer>
