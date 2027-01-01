<CsoundSynthesizer>
; Gesture 3: It goes by
; Study Room Francis Dhomont, Dr.B's Csound Instrument Library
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
instr 1                              ; always the same material, a clang and a cloud of small cracks. Only the curves are different
kenv   expseg .01, p3*.5, 1, p3*.5, .01
kcol   expseg 500, p3*.5, 7000, p3*.5, 500
kshift = 1+.05*cos(3.14159*line:k(0, p3, 1))   ; what comes near is a little higher
aton   = poscil(.2, 196*kshift)+poscil(.15, 287*kshift)+poscil(.12, 431*kshift)+poscil(.1, 655*kshift)+poscil(.07, 1013*kshift)+poscil(.05, 1523*kshift)
aice   dust2 .9, 260
aice   butterbp aice, 2400, 3000
asig   = (aton+aice*1.6)*a(kenv)
asig   butterlp asig, kcol
asig   = asig*linseg:a(0, .002, 1, p3-.01, 1, .008, 0)*1.5
aL, aR pan2 asig, line:k(.05, p3, .95)
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the hall
awL, awR reverbsc gaL, gaR, .86, 7000
       outs tanh((gaL+awL*.35)*.9), tanh((gaR+awR*.35)*.9)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 1 .1 4
i 90 0 7
e
</CsScore>
</CsoundSynthesizer>
