<CsoundSynthesizer>
; The first stroke rings into the silence
; Study Room Toru Takemitsu, Dr.B's Csound Instrument Library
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
instr 1                              ; a low stroke: wood, skin, and the ground under it. p5: how long it may ring
aenv   expon 1, p5, .001
asig   = poscil(p4, 92)*aenv+poscil(p4*.5, 213)*aenv^2+poscil(p4*.35, 377)*aenv^3+poscil(p4*.3, 611)*aenv^5
asig   = asig+butterbp:a(rand:a(p4*2), 700, 500)*expon:a(1, .08, .001)
asig   = asig*linseg:a(0, .003, 1, p3-.02, 1, .016, 0)
       outs asig, asig
gaL    = gaL+asig*p6
gaR    = gaR+asig*p6
endin

instr 2                              ; something that is hardly there: a breath, and a tone in it
kenv   linseg 0, p3*.6, 1, p3*.4, 0
asig   butterbp pinker(), 587, 60
asig   = (asig*3+poscil(.05, 587))*kenv*p4
       outs asig*.8, asig
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, 0.93, 7000
       outs tanh((gaL+awL*0.45)*1), tanh((gaR+awR*0.45)*1)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .2 7 .24 9 .6
i 1 7 4 .24 5 .6
i 90 0 11
e
</CsScore>
</CsoundSynthesizer>
