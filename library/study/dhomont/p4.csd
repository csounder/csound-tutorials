<CsoundSynthesizer>
; Gesture 4: It stands, and it shimmers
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
kenv   linseg 0, 1, .55, p3-2, .55, 1, 0
kcol   = 2600+1900*lfo:k(1, .7)+900*randi:k(1, 3)
kshift = 1   ; what comes near is a little higher
aton   = poscil(.2, 196*kshift)+poscil(.15, 287*kshift)+poscil(.12, 431*kshift)+poscil(.1, 655*kshift)+poscil(.07, 1013*kshift)+poscil(.05, 1523*kshift)
aice   dust2 .9, 260
aice   butterbp aice, 2400, 3000
asig   = (aton+aice*1.6)*a(kenv)
asig   butterlp asig, kcol
asig   = asig*linseg:a(0, .002, 1, p3-.01, 1, .008, 0)*1.5
aL, aR pan2 asig, .5+.35*lfo:k(1, .31)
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
i 1 .1 5
i 90 0 7
e
</CsScore>
</CsoundSynthesizer>
