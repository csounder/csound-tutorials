<CsoundSynthesizer>
; A melody of seven tones. Dr.B & Dr.C
; 1. Modified: one number moves. By Dr.B & Dr.C
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1
gaDocL init 0                         ; NEW: all sounds meet here
gaDocR init 0
giDocG init 1.75                    ; NEW: how loud. Measured, so that no version is too loud

instr 1
 kenv = linseg:k(0, .01, 1, p3-.31, .5, .3, 0)
 asig = vco2(.3, cpsmidinn(p4))
 asig = moogladder(asig, linseg:k(250, p3*.4, 5000, p3*.6, 250), .25)*kenv   ; MODIFIED: here was 1500. Now it goes from 250 to 5000 and back
 gaDocL = gaDocL+(asig)
 gaDocR = gaDocR+(asig)
endin

instr 990                            ; NEW: the way out
aL    = gaDocL/1*giDocG
aR    = gaDocR/1*giDocG
aL    clip aL, 0, .9, .6               ; a soft ceiling: nothing goes above .9
aR    clip aR, 0, .9, .6
      outs aL*1, aR*1
      clear gaDocL, gaDocR
endin
alwayson 990
</CsInstruments>
<CsScore>
i 1 0 0.7 52
i 1 0.6 0.7 59
i 1 1.2 0.7 64
i 1 1.8 1.3 67
i 1 3 0.7 66
i 1 3.6 0.7 64
i 1 4.2 2.6 59
f 0 7.3
e
</CsScore>
</CsoundSynthesizer>
