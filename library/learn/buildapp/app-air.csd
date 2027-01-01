<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0

instr 1                              ; a field: x is the pitch, y is the color
kx     chnget "x"                    ; From left to right, 0, 1, .5
ky     chnget "y"                    ; From bottom to top, 0, 1, .4
kvib   chnget "vibrato"              ; Vibrato, 0, 1, .4
kpen[] fillarray 0, 2, 4, 7, 9
kn     = int(kx*14.99)
knote  = 48+12*int(kn/5)+kpen[kn % 5] ; a scale without wrong notes
kcps   portk cpsmidinn(knote), .05
ky     portk ky, .05
kcps   = kcps*cent(25*kvib*poscil:k(1, 5.4))
asig   = poscil(.25, kcps)+ky*poscil(.2, kcps*2)+ky*ky*poscil(.2, kcps*3)+ky^3*poscil(.15, kcps*4)
asig   = .6*asig*linsegr:a(0, .06, 1, .3, 0)
       outs asig, asig
gaL    = gaL+asig*.4
gaR    = gaR+asig*.4
endin

instr 99
aL, aR reverbsc gaL, gaR, .85, 8000
       outs aL, aR
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 99 0 36000
</CsScore>
</CsoundSynthesizer>
