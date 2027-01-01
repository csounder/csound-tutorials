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

instr 1                              ; one button: it rains until you press again
kden   chnget "rain"                 ; How hard it rains, 0, 1, .4
kwin   chnget "wind"                 ; Wind, 0, 1, .4
kthu   chnget "far"                  ; How far away the thunder is, 0, 1, .7
kden   portk kden, .2
kwin   portk kwin, .3
adrp   dust2 .8, 3+900*kden*kden
aL     butterbp adrp, 2600, 2500
aR     butterbp delay(adrp, .013), 3300, 2500
ahis   pinker
ahis   butterhp ahis*.05*kden, 2000
kgst   rspline .3, 1, .1, .5
awin   butterbp pinker(), 250+700*kgst*kwin, 120
awin   = awin*kwin*kgst*1.1
kth    rspline -1, 1, .05, .2
athu   butterlp pinker(), 90+120*(1-kthu)
athu   = athu*max(0, kth)*(1.2-kthu)*1.6
aenv   linsegr 0, .5, 1.7, 1, 0
       outs (aL*.5+ahis+awin+athu)*aenv, (aR*.5+ahis+delay(awin, .01)+athu)*aenv
gaL    = gaL+aL*.15
gaR    = gaR+aR*.15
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
