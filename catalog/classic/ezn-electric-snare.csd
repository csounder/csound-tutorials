<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-electric-snare.csd: Electric Snare
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Electric Snare
; by Hans Mikelson March 2000
          zakinit   50, 50                        ; May need this later

; Electric Snare
          instr     25

idur      =         p3                            ; Duration
iamp      =         p4                            ; Amplitude
ifqc      =         cpspch(p5)                    ; Pitch to frequency
ipanl     =         sqrt(p6)                      ; Pan left
ipanr     =         sqrt(1-p6)                    ; Pan right
irez      =         .9+p7*.1                      ; Tone
ispdec    =         p8                            ; Spring decay
ispton    =         p9                            ; Spring tone
ispmix    =         p10                           ; Spring mix
ispq      =         p11                           ; Spring Q

kdclk     linseg    1, idur-.002, 1, .002, 0      ; Declick envelope
aamp      linseg    1, .2/ifqc, 1, .2/ifqc, 0, idur-.002, 0 ; An amplitude pulse
aampr     expseg    .1, .002, 1, .2*ispdec, .005  ; Noise envelope

arnd      rand      1, .5, 1                      ; High quality noise
arnd      =         (arnd-.5)*2*aampr             ; Make it positive and negative

ahp1      rezzy     arnd, 2700*ispton, 5*ispq, 1  ; High pass rezzy based at 2700
ahp2      butterbp  arnd, 2000*ispton, 500/ispq   ; Generate an undertone
ahp3      butterbp  arnd, 5400*ispton, 500/ispq   ; Generate an overtone
ahp       pareq     ahp1+ahp2*.7+ahp3*.3, 15000, .1, .707, 2 ; Attenuate the highs a bit

aosc1     vco       1, 400, 2, 1, 1, 1            ; Use a pulse of the vco to stimulate the filters
aosc      =         -aosc1*aamp                   ; Multiply by the envelope pulse
aosc2     butterlp  aosc, 12000                   ; Lowpass at 12K to take the edge off

asig1     moogvcf   aosc, ifqc, .9*irez           ; Moog filter with high resonance for basic drum tone
asig2     moogvcf   aosc*.5, ifqc*2.1, .75*irez   ; Sweeten with an overtone

; Mix drum tones, pulse and noise signal & declick
aout      =         (asig1+asig2+aosc2*.1+ahp*ispmix)*iamp*kdclk*2

          outs      aout*ipanl, aout*ipanr        ; Output the sound

          endin
</CsInstruments>
<CsScore>
; Electric Snare
; by Hans Mikelson March 2000
f 1 0 65536 10 1

; Electric Snare
;    Sta    Dur  Amp  Pitch Pan HitQ SprDec SprTone SprMix SprQ
i 25 0.0000 .25  0    7.02  .5  1.3  1      1       1      1
i 25 0.2500 .    .348 .     .   .    .      .       .      .
i 25 0.7500 .    .348 .     .   .    .      .       .      .
i 25 1.2500 .    .348 .     .   .    .      .       .      .
i 25 1.3750 .    .174 .     .   1.2  .7     .       .      .
i 25 1.7500 .    .348 .     .   1.3  1      .       .      .
i 25 2.0000 .125 .087 .     .   1.1  .7     .       .      .
i 25 2.0625 .    .174 .     .   .    .      .95     .      .
i 25 2.1250 .    .116 .     .   .    .      .90     .      .
i 25 2.1875 .    .174 .     .   .    .      .95     .      .
i 25 2.2500 .25  .348 .     .   1.3  1      1       .      .
i 25 2.7500 .    .348 .     .   1.2  .      .       .      .
i 25 3.2500 .125 .313 .     .   1.3  1      .       .      .
i 25 3.3125 .    .116 .     .   1.1  .7     .       .      .
i 25 3.3750 .    .174 .     .   1.2  .      .       .      .
i 25 3.4375 .    .313 .     .   1.3  1      .       .      .
i 25 3.7500 .25  .348 .     .   .    .      .       .      .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
i 25 0.0000 .25  0    7.02 .5 1.3 1  1   1 1
i 25 0.2500 .    .348 .    .  .   .  .   . .
i 25 0.7500 .    .348 .    .  .   .  .   . .
i 25 1.2500 .    .348 .    .  .   .  .   . .
i 25 1.3750 .    .174 .    .  1.2 .7 .   . .
i 25 1.7500 .    .348 .    .  1.3 1  .   . .
i 25 2.0000 .125 .087 .    .  1.1 .7 .   . .
i 25 2.0625 .    .174 .    .  .   .  .95 . .
i 25 2.1250 .    .116 .    .  .   .  .90 . .
i 25 2.1875 .    .174 .    .  .   .  .95 . .
i 25 2.2500 .25  .348 .    .  1.3 1  1   . .
i 25 2.7500 .    .348 .    .  1.2 .  .   . .
i 25 3.2500 .125 .313 .    .  1.3 1  .   . .
i 25 3.3125 .    .116 .    .  1.1 .7 .   . .
i 25 3.3750 .    .174 .    .  1.2 .  .   . .
i 25 3.4375 .    .313 .    .  1.3 1  .   . .
i 25 3.7500 .25  .348 .    .  .   .  .   . .
s
;    Sta    Dur   Amp  Pitch Pan HitQ SprDec SprTone SprMix SprQ
i 25 0.0000 .125  .116 7.00  1   1.0  .7     1       1      1
i 25 +      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     .267 .     0   1.4  .      .       .      .
i 25 .      .0625 .116 7.04  0   1.4  .5     .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     <    .     <   .    .      .       .      .
i 25 .      .     .29  .     1   1.0  .      .       .      1.2
</CsScore>
</CsoundSynthesizer>
