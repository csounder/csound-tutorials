<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-risset-drum-keys.csd: Risset's Drum on the Keys
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; DRUM.O
; THIS IS THE CSOUND CODE FOR THE DRUM INSTRUMENT BASED ON
; RISSET'S INTRODUCTORY CATALOG OF COMPUTER SYNTHESIZED SOUNDS
; SEE PP.93-94 AND FIGURE 3.26 IN "COMPUTER MUSIC" - DODGE

          instr     1
knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc/2, 0, .2, .01
p3        =         1             ; INITIALIZATION
i1        =         1/p3          ; ONCE PER DURATION - FOR ENVELOPES
i3        =         .702/2        ; THESE THREE ASSIGNMENTS BALANCE THE THREE
i4        =         .702/6        ; BRANCHES OF THE DRUM INSTRUMENT
i5        =         .0916/2.5

; BRANCH 1 - NOISE
a1        oscili    i3, i1, 2     ; GENERATE STEEP EXPONENTIAL ENVELOPE
a1        randi     a1, 400       ; GENERATE BAND OF NOISE WITH FREQ. GIVEN BY P6
a1        oscili    a1, 500, 4    ; USE NOISE BAND FOR AMP INPUT - RING MOD.

; BRANCH 2 - INHARM
a2        oscili    i4, i1, 2     ; STEEP ENVELOPE WITH LOWER AMPLITUDE THAN A1
a2        oscili    a2, knote*.1, 3 ; GENERATE INHARMONIC PARTIALS - 1,1.6,2.2,2.3

; BRANCH 3 - FUND
a3        oscili    i5, i1, 1     ; DECAY OF F1 IS LESS STEEP THAN F2
a3        oscili    a3, knote, 4  ; GENERATES FUNDAMENTAL TONE

; GLOBAL ENVELOPE TO PREVENT CLICKING
a4        linseg    1, p3-.05, 1, .05, 0, .01, 0
          outall    (a4*(a1+a2+a3))*kgate
          endin
</CsInstruments>
<CsScore>
; RISSET'S SCORE FOR DRUM SOUND

; AMP ENVELOPES

f 1 0 512 5 1 512 .004

f 2 0 512 5 1 512 .00012

; WAVEFORMS

f 3 0 512 9 10 1 0 16 1.5 0 22 2 0 23 1.5 0

f 4 0 512 9 1 1 0

;        start   dur     freq    amp     cps(noise)

; I1      1.00    1       6.0     24000   400

; I1      2.00    1       .       27000   .

; I1      2.01    .3      .       25000   .

; I1      2.33    .       .       26000   .

; I1      2.66    .       .       22000   .

; I1      3.00    .5      .       24000   .

; I1      3.50    .       .       .       .

; I1      4.06    .       .       5000    .

; I1      4.12    .       .       <       .

; I1      4.18    .       .       <       .

; I1      4.25    .       .       <       .

; I1      4.31    .       .       <       .

; I1      4.37    .       .       <       .

; I1      4.45    .       .       <       .

; I1      4.50    .       .       <       .

; I1      4.56    .       .       <       .

; I1      4.62    .       .       <       .

; I1      4.69    .       .       <       .

; I1      4.75    .       .       <       .

; I1      4.81    .       .       <       .

; I1      4.87    .       .       <       .

; I1      4.93    .       .       <       .

; I1      5.00    2       .       30000   .

; I1      5.01    3       .       22000   .

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
