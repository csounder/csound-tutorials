<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; A buzz speaks through the body of a viola: linear prediction
; One phrase, three ways: from the study room on Barry Vercoe. Dr.B & Dr.C, December 2026
; needs the file sf_GMbank.sf2, from the Csound manual, in the same folder
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giGM   sfload "sf_GMbank.sf2"
gip    sfpreset 41, 0, giGM, 41      ; the viola of the sound font
giSine ftgen 351, 0, 8192, 10, 1
giCos  ftgen 352, 0, 8192, 11, 1
giRise ftgen 353, 0, 129, 5, .01, 128, 1

instr 1                              ; p4 key, p5 loudness
ihz    = cpsmidinn(p4)
aenv   envlpx 1, min(.06, p3*.3), p3, min(.12, p3*.45), giRise, .4, .01   ; how the tone begins, stays and ends
kvib   oscili .005*linseg(0, .2, 0, .35, 1, 1, 1), 5.5, giSine
ik     = int(p4+.5)
aL, aR sfplay3 95, ik, 1, ihz, 41, 1, 0
abody  = (aL+aR)/32768
abuzz  gbuzz .4, ihz*(1+kvib), int(9000/ihz), 1, .9, giCos
an     rand .05+.1*p5
asig   lpcfilter abuzz+an, abody, 1, 256, 1024, 24
asig   balance asig, abuzz, 20
asig   = asig*linseg(0, .025, 0, .03, 1, 1, 1)   ; the analysis needs a moment
asig   tone asig, 6500
asig   limit asig, -.5, .5
asig   = asig*aenv*p5*3.013
gaL    = gaL+asig
gaR    = gaR+asig
endin

instr 98                             ; the room
aL, aR reverbsc gaL, gaR, .72, 6500
outs   gaL*.8+aL*.22, gaR*.8+aR*.22
gaL    = 0
gaR    = 0
endin
</CsInstruments>
<CsScore>
i98 0 13
i1 0     0.58  53 0.6
i1 0.55  0.48  60 0.55
i1 1     0.33  63 0.7
i1 1.3   0.33  66 0.75
i1 1.6   1.23  71 0.85
i1 3.1   0.73  64 0.6
i1 3.8   0.38  61 0.7
i1 4.15  1.13  69 0.8
i1 5.6   0.53  58 0.6
i1 6.1   0.53  56 0.5
i1 6.6   0.43  55 0.45
i1 7     4.03  50 0.7
e
</CsScore>
</CsoundSynthesizer>
