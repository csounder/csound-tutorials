<CsoundSynthesizer>
; The list, and then riffled like cards
; Study Room Joachim Heintz, Dr.B's Csound Instrument Library
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giOld[] fillarray 330, 392, 523.25, 440, 659.26, 587.33, 880, 784   ; the list
giNew[] init 8
indx  = 0
while indx < 8 do
 giNew[indx] = giOld[(indx%2 == 1 ? 4 : 0)+int(indx/2)]                      ; the machine
 indx = indx+1
od
instr 1                              ; plays a list. p4 = 0 the old one, 1 the new one
indx  = 0
while indx < 8 do
      schedule 2, indx*.3, 1.4, (p4 == 0 ? giOld[indx] : giNew[indx]), .2+.6*indx/7
 indx = indx+1
od
endin
instr 2
asig  = poscil:a(1, p4)+poscil:a(expon:a(.35, .6, .001), p4*2.32)+poscil:a(expon:a(.2, .3, .001), p4*4.25)
asig  = asig*transeg:a(0, .002, 2, 1, p3-.05, -6, 0, .04, 0, 0)*.24
aL, aR pan2 asig, p5
gaL  = gaL+aL
gaR  = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.85, 7000
       outs tanh((gaL+awL*0.2)*1.0), tanh((gaR+awR*0.2)*1.0)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .1 .1 0
i 1 3.3 .1 1
i 90 0 8
e
</CsScore>
</CsoundSynthesizer>
