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
kbri   chnget "metal"                ; How much metal, 0, 1, .5
ilen   chnget "ring"                 ; How long it rings, 1, 9, 5
khal   chnget "hall"                 ; Hall, 0, 1, .5
icps   = cpsmidinn(p4)
ilen   = max(.5, ilen)
       xtratim ilen
aenv   expseg .001, .003, 1, ilen, .001, 1, .001
amod   poscil icps*6*port(kbri, .05)*aenv*aenv, icps*1.4
asig   poscil .6, icps+amod
asig   = (asig+poscil(.16, icps*2.76)*aenv)*aenv*p5/127
aL, aR pan2 asig, .2+.6*(p4 % 7)/6
       outs aL, aR
gaL    = gaL+aL*khal
gaR    = gaR+aR*khal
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
