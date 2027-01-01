<CsoundSynthesizer>
; The spiral
; Study Room Roger Reynolds, Dr.B's Csound Instrument Library
; An Outcry, and What Came of It
; Made with Csound Spirals, Dr.B's Csound Instrument Library
; One phrase, and everything else is a fragment of it.
; p5 and p6 say where in the phrase a fragment begins and where it ends. If p6 is smaller, it runs backwards.
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gkRoom init 0.4
gkVol  init 1
gaL    init 0
gaR    init 0

giPit  ftgen 11, 0, -200, -2, 72, 72.01, 72.02, 72.03, 72.04, 72.05, 72.06, 72.07, 72.08, 72.09, 72.1, 72.11, 72.12, 72.13, 72.14, 72.15, 72.16, 72.17, 72.18, 72.19, 72.2, 72.21, 72.22, 72.23, 72.24, 72.25, 72.26, 72.27, 72.28, 72.29, 72.3, 72.31, 72.32, 72.33, 72.34, 72.35, 72.36, 72.37, 72.38, 72.39, \
                 72.39, 72.39, 79, 79, 79, 79, 79, 79, 79, 79, 74, 74, 74, 74, 74, 74, 74, 74, 83, 83, 83, 83, 83, 83, 83, 83, 81, 81.193, 81.297, 81.259, 81.087, 80.843, 80.621, 80.505, 80.533, 80.687, 80.891, 81.054, 81.097, 80.994, \
                 80.78, 80.534, 80.351, 80.298, 80.389, 80.577, 80.774, 80.89, 80.867, 80.707, 80.466, 80.238, 80.108, 80.122, 80.265, 80.469, 80.64, 80.697, 80.609, 80.402, 80.155, 79.962, 79.895, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 79.972, 70, 70, 70, 70, \
                 70, 70, 70, 70, 77, 77, 77, 77, 77, 77, 77, 77, 68, 67.983, 67.966, 67.948, 67.931, 67.914, 67.897, 67.879, 67.862, 67.845, 67.828, 67.81, 67.793, 67.776, 67.759, 67.741, 67.724, 67.707, 67.69, 67.672, 67.655, 67.638, 67.621, 67.603, 67.586, 67.569, 67.552, 67.534, \
                 67.517, 67.5, 67.483, 67.466, 67.448, 67.431, 67.414, 67.397, 67.379, 67.362, 67.345, 67.328, 67.31, 67.293, 67.276, 67.259, 67.241, 67.224, 67.207, 67.19, 67.172, 67.155, 67.138, 67.121, 67.103, 67.086, 67.069, 67.052, 67.034, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017, 67.017
giAmp  ftgen 12, 0, -200, -2, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.726, 0.7, 0.676, 0.652, 0.629, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, \
                 0, 0, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.726, 0.7, 0.676, 0.652, 0.629, 0.62, \
                 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.965, 0.931, 0.899, 0.867, \
                 0.837, 0.808, 0.779, 0.752, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.965, 0.931, 0.899, 0.867, 0.837, 0.808, 0.779, 0.752, 0.726, 0.7, 0.676, 0.652, 0.629, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, \
                 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0.62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

instr 1                              ; the phrase: a tube, and the breath in it
kx     line p5, p3, p6               ; the needle: where in the phrase we are. It can also go backwards
kpit   tablei kx, 11, 1
kamp   tablei kx, 12, 1
kcps   = cpsmidinn(portk(kpit, .006, i(kpit)))*p8
kamp   portk kamp, .008
kvib   = 1+.004*poscil:k(1, 5.2)
asig   = poscil(.6, kcps*kvib)+poscil(.28, kcps*2*kvib)+poscil(.12, kcps*3)+poscil(.05, kcps*4)
abr    butterbp pinker(), kcps*2, kcps
asig   = asig+abr*.9
asig   = asig*a(kamp)*p4*linseg:a(0, .02, 1, max(.005, p3-2*.02), 1, .02, 0)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 2                              ; the spiral: the same tube, seen very closely
kx     line p5, p3, p6               ; the needle: where in the phrase we are. It can also go backwards
kpit   tablei kx, 11, 1
kamp   tablei kx, 12, 1
kcps   = cpsmidinn(portk(kpit, .006, i(kpit)))*p8
kamp   portk kamp, .008
asig   foscili .7, kcps, 1, 1, .6+1.6*p4, -1
abr    butterbp pinker(), kcps*3, kcps
asig   = asig+abr*1.1
asig   = asig*a(kamp)*p4*linseg:a(0, .006, 1, max(.005, p3-2*.006), 1, .006, 0)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 3                              ; the split: fragments, and half of them backwards
kx     line p5, p3, p6               ; the needle: where in the phrase we are. It can also go backwards
kpit   tablei kx, 11, 1
kamp   tablei kx, 12, 1
kcps   = cpsmidinn(portk(kpit, .006, i(kpit)))*p8
kamp   portk kamp, .008
asig   = poscil(.5, kcps)+poscil(.35, kcps*2.003)+poscil(.2, kcps*3.01)+poscil(.15, kcps*5.02)
asig   = asig+butterbp:a(pinker(), kcps*4, kcps*1.5)*.6
asig   = asig*a(kamp)*p4*linseg:a(0, .008, 1, max(.005, p3-2*.008), 1, .008, 0)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 4                              ; the long stretch: a moment under the microscope
kx     line p5, p3, p6               ; the needle: where in the phrase we are. It can also go backwards
kpit   tablei kx, 11, 1
kamp   tablei kx, 12, 1
kcps   = cpsmidinn(portk(kpit, .006, i(kpit)))*p8
kamp   portk kamp, .008
krnd   = 1+.006*randi:k(1, 4.3, 2)
kth    = .5+.5*sin(6.2832*timeinsts()*.13+p7*9)
asig   = poscil(.45, kcps*krnd)+poscil(.3*kth, kcps*2)+poscil(.25*(1-kth), kcps*3)+poscil(.15*kth, kcps*5)+poscil(.1*(1-kth), kcps*7)
asig   = asig+butterbp:a(pinker(), kcps*2, 300)*.8
asig   = asig*a(kamp)*p4*linseg:a(0, 1.2, 1, max(.005, p3-2*1.2), 1, 1.2, 0)
aL, aR pan2 asig, p7
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 5                              ; the ground: the tones on which the phrase rests
asig   = vco2(p4*.5, p5)+vco2(p4*.5, p5*1.004)
asig   butterlp asig, 300+p5*2*(1+.5*poscil:k(1, .11))
asig   = asig*linseg:a(0, min(2, p3*.3), 1, max(.01, p3-min(5, p3*.7)), 1, min(3, p3*.4), 0)
aL, aR pan2 asig, p6
gaL    = gaL+aL
gaR    = gaR+aR
endin

instr 90                             ; the room, and out
awL, awR reverbsc gaL, gaR, 0.87, 7500
       outs tanh((gaL+awL*gkRoom)*gkVol*.8), tanh((gaR+awR*gkRoom)*gkVol*.8)
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i 2 0.100 0.112 0.183 0.300 0.328 0.536 1
i 2 0.204 0.112 0.199 0.272 0.300 0.440 1
i 2 0.309 0.152 0.224 0.314 0.352 0.596 1
i 2 0.450 0.152 0.241 0.248 0.286 0.380 1
i 2 0.591 0.205 0.266 0.333 0.384 0.656 1
i 2 0.781 0.205 0.283 0.216 0.267 0.320 1
i 2 0.971 0.276 0.308 0.359 0.428 0.716 1
i 2 1.228 0.276 0.325 0.172 0.241 0.260 1
i 2 1.485 0.373 0.350 0.393 0.486 0.776 1
i 2 1.831 0.373 0.366 0.114 0.207 0.200 1
i 2 2.178 0.503 0.392 0.440 0.565 0.836 1
i 2 2.646 0.503 0.408 0.035 0.160 0.140 1
i 2 3.114 0.679 0.433 0.503 0.672 0.896 1
i 2 3.746 0.679 0.450 0.000 0.170 0.080 1

i 90 0 7.42
e
</CsScore>
</CsoundSynthesizer>
