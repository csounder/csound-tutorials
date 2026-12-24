<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-vcomb.csd: Comb That Moves
; Jonathan Murphy, Charles Gran. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Jonathan Murphy and Charles Gran 2007

; new, and important. Make sure that midi note events are only
; received by instruments that actually need them.

; turn default midi routing off

; route note events on channel 1 to instr 1

; Define your midi controllers

; Initialize MIDI controllers

gaosc     init      0

; Define an opcode to "smooth" the MIDI controller signal
          opcode    smooth, k, k
kin       xin
kport     linseg    0, 0.0001, 0.01, 1, 0.01
kin       portk     kin, kport
          xout      kin
          endop

          instr     1
; Generate a sine wave at the frequency of the MIDI note that triggered the intrument
ifqc      =         cpsmidinn(p4)
iamp      =         .885*p5/127
aenv      linenr    iamp, .01, .1, .01  ; envelope
a1        oscil     aenv, ifqc, 1
; All sound goes to the global variable gaosc
gaosc     =         gaosc + a1
          endin

          instr     198                 ; ECHO
kcmbsnd   init      0.5                 ; controller 21, 0 to 1
ktime     init      3.005               ; controller 22, 0.01 to 6
kloop     init      0.505               ; controller 23, 0.01 to 1
; Receive MIDI controller values and then smooth them
kcmbsnd   smooth    kcmbsnd
ktime     smooth    ktime
kloop     smooth    kloop
imaxlpt   =         1                   ; max loop time
; Create a variable reverberation (delay) of the gaosc signal
acomb     vcomb     gaosc, ktime, kloop, imaxlpt, 1
aout      =         (acomb * kcmbsnd) + gaosc * (1 - kcmbsnd)
          outs      aout, aout
gaosc     =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 198 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
