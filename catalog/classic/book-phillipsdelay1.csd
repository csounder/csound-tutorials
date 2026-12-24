<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-phillipsdelay1.csd: Delay in Three Steps
; Dave Phillips. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; dlaydemo.orc - demonstrates delay with a swept oscil
; dave phillips

; gaSend is the input to the delay line instr
gaSend    init      0                  ; we want initialized clean

          instr     01                 ; a simple oscil instrument -----------------------------

idur      =         p3                 ; duration of note
iamp      =         p4                 ; amplitude of oscil
istrt     =         p5                 ; start freq of oscil sweep
iend      =         p6                 ; end freq of oscil sweep
igate     =         .05                ; gate times for linen
ifn       =         1                  ; function table for sine

aSweep    line      istrt, idur, iend  ; generate sweep control sig
aSig      oscil     iamp, aSweep, ifn  ; generate swept sine tone
aDir      linen     aSig, igate, idur, igate ; de-click

gaSend    =         aDir
          outs1     aDir               ; direct sound out the left channel
          endin

          instr     101                ; simple delay line ---------------------------------

idlatim   =         p4                 ; p4 determines the delay time

aDelay    delay     gaSend, idlatim    ; delay it
          outs2     aDelay             ; delayed sound out the right channel
          endin

          instr     102                ; delay line with one tap ------------------------------------

igain     =         p4                 ; gain of final delay out relative to tap
itap1     =         p5                 ; p5 is delay time of tap
idlatim   =         p6                 ; p6 determines the final delay time

aDelay    delayr    idlatim            ; final delay
aTap      deltap    itap1              ; delay tap
          delayw    gaSend             ; delay line input

aMix      =         aTap+(aDelay*igain)
          outs2     aMix               ; delayed sound out the right channel
          endin
</CsInstruments>
<CsScore>
; dlaydemo.sco - let's hear it

f 1 0 16384 10 1  ; simple sine

; p1  p2 p3 p4   p5  p6
i 101 0  26 5  ; initialize the delay line
i 1   0  20 .702 100 1000  ; play a note

i 102 30 26 .75  2.5  5  ; initialize tapped delay line
i 1   30 20 .491 1000 100  ; play a note
e
</CsScore>
</CsoundSynthesizer>
