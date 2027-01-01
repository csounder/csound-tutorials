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

instr 1                              ; p4 is the key, p5 is how hard
kbig   chnget "big"                  ; The big knob, 0, 1, .3
iatt   chnget "slow"                 ; How slowly it begins, .02, 2, .3
khal   chnget "hall"                 ; Hall, 0, 1, .4
kbig   portk kbig, .05
icps   = cpsmidinn(p4)
iatt   = max(.01, iatt)
asig   = vco2(.16, icps)+vco2(.16, icps*1.004)+kbig*vco2(.13, icps*2.003)
asig   moogladder asig, min(14000, 200*30^kbig+icps), .25
asig   = asig*linsegr:a(0, iatt, 1, 1, 0)*p5/127*1.5
       outs asig, asig
gaL    = gaL+asig*khal
gaR    = gaR+asig*khal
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
