<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

instr 1                              ; one button: a drum machine that plays until you press again
kbpm   chnget "tempo"                ; Tempo, 60, 180, 112
kbus   chnget "busy"                 ; How busy, 0, 1, .5
kton   chnget "tone"                 ; From dull to bright, 0, 1, .5
kstp   init -1
ktr    metro kbpm/15
if ktr == 1 then
  kstp   = (kstp+1) % 16
  schedulek((kstp % 8 == 0 || (kstp == 10 && kbus > .3) ? 2 : 9), 0, .4)
  schedulek((kstp % 8 == 4 || (kstp == 15 && kbus > .6) ? 3 : 9), 0, .3)
  schedulek((kstp % 4 == 2 || random:k(0, 1) < kbus*.7 ? 4 : 9), 0, .1)
endif
endin

instr 2
       outall poscil(.7, 45+160*expon:k(1, .05, .1))*expon:a(1, p3, .001)*.8
endin

instr 3
itone  chnget "tone"
asig   = butterbp(rand:a(1), 1200+2500*itone, 2500)+poscil(.3, 190)
       outall asig*expon:a(1, p3*.6, .001)*.4
endin

instr 4
itone  chnget "tone"
       outall butterhp(rand:a(.5), 5000+5000*itone)*expon:a(1, .05, .001)*.3
endin

instr 9
       turnoff
endin
</CsInstruments>
<CsScore>
f 0 36000
</CsScore>
</CsoundSynthesizer>
