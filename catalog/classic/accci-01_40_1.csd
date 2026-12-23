<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; accci-01_40_1.csd: A Pitch Contour from a Table
; John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ACCCI:     01_40_1.ORC
; synthesis: simple(01),
; basic instrument with continuous pitch control mechanism:
; optional LFO modulation of frequency(40)
; coded:     jpg 10/93

          instr     1                   ; ****************************************************************
idur      =         p3
if1       =         p4                  ; chooses waveform
iamp2     =         p5                  ; determines frequency of note event together with if2
irate     =         p6/idur             ; repetition rate of LFO
if2       =         p7                  ; chooses frequency control function
iamp3     =         p8                  ; amplitude of note
if3       =         p9                  ; chooses envelope shape

a3        oscili    iamp3, 1/idur, if3  ; envelope
a2        oscili    iamp2, irate, if2   ; LFO modulation of pitch
a1        oscili    a3, a2, if1         ; waveform
          outall    a1

          endin
</CsInstruments>
<CsScore>
; ACCCI: 01_40_1.SCO
; coded: jpg 10/93

; GEN functions
; waveforms
f 1 0 2048 10 1 .4 .2 .1 .1 .05  ; six harmonics
f 2 0 1024 10 1  ; sinus
f 41 0 512 7 0 128 10 256 -10 128 0  ; sawtooth

; envelope
f 31 0 512 7 0 1 0 79 .5 60 .5 20 .99 120 .4 140 .6 92 0

; pitch control functions (LFO)
f 32 0 512 7 .895 512 .99  ; gen07 line segments 10% rise
f 33 0 512 7 1 512 1  ; 0% rise
f 34 0 512 7 .99 512 .99  ; 0% rise
f 35 0 512 7 1 512 .5  ; oct down
f 36 0 512 7 1 102 1 102 .8 102 .85 102 .7 104 .2  ; more complex

f 37 0 512 7 .999 50 .999 412 .85 50 .85  ; third down
f 38 0 512 7 .999 20 .999 472 .235 20 .235  ; ~two octs down
f 39 0 512 7 .999 25 .999 462 .06 25 .06  ; sixth down
f 40 0 512 7 .25 30 .25 110 .5 60 .25 10 .25 60 .5 20 .75 222 .5

; score
;                          freq LFO           amp
;   instr 1  if1 iamp2 irate if2 iamp3 if3
i 1 1     .5 1   988   1     32  .244  31
i 1 2     .  .   .     .     33  .     .  ; pitch control is if2
i 1 3     .  .   .     .     34  .     .
i 1 4     3  .   .     .     35  .     .
i 1 +     .  .   .     .     36  .     .

s
; section 2: carrier is sinus, LFO is f37 at 4 times a note
;   instr 1  if1 iamp2 irate if2 iamp3 if3
i 1 0     18 2   208   4     37  .244  31

s
; section 3: carrier sawtooth, LFO is f40 at 2.2 times a note
;   instr 1  if1 iamp2 irate if2 iamp3 if3
i 1 0     18 41  1864  2.2   40  .244  31

e
</CsScore>
</CsoundSynthesizer>
