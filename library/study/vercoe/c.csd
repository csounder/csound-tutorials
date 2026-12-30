<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; Nothing is recorded: a buzz, and three resonances for the wooden box
; One phrase, three ways: from the study room on Barry Vercoe. Dr.B & Dr.C, December 2026
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

gaL    init 0
gaR    init 0
giSine ftgen 351, 0, 8192, 10, 1
giCos  ftgen 352, 0, 8192, 11, 1
giRise ftgen 353, 0, 129, 5, .01, 128, 1

instr 1                              ; p4 key, p5 loudness
ihz    = cpsmidinn(p4)
aenv   envlpx 1, min(.06, p3*.3), p3, min(.12, p3*.45), giRise, .4, .01   ; how the tone begins, stays and ends
kvib   oscili .005*linseg(0, .2, 0, .35, 1, 1, 1), 5.5, giSine
asrc   gbuzz .5, ihz*(1+kvib), int(9000/ihz), 1, .78, giCos
a1     reson asrc, 220, 60, 1
a2     reson asrc, 600, 160, 1
a3     reson asrc, 1500, 420, 1
asig   = asrc*.4+a1*.3+a2*.3+a3*.2
asig   tone asig, 5000
asig   = asig*aenv*p5*3.228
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
