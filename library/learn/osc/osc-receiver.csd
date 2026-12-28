<CsoundSynthesizer>
<CsOptions>
-odac -b 256 -B 1024
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

giport OSCinit 7770                  ; open the door, once, for everybody

instr 1                              ; this one never sleeps: it waits for letters
kfrq   init 220
kamp   init .3
kcut   init .5
nextnote:                            ; more than one letter can wait at the door
kgot   OSClisten giport, "/synth/note", "ff", kfrq, kamp
if kgot == 1 then
       event "i", 2, 0, 1.5, kfrq, kamp
       printks "/synth/note %.1f Hz, %.2f\n", 0, kfrq, kamp
       kgoto nextnote
endif
kgot2  OSClisten giport, "/synth/filter", "f", kcut
       chnset kcut, "cut"
endin

instr 2                              ; and this one plays
kcut   chnget "cut"
kcut   portk kcut, .05
asig   = vco2(.5, p4)+vco2(.4, p4*1.004)
asig   moogladder asig, 200*2^(5*limit(kcut, 0, 1)), .3
       outall asig*expon:a(1, p3, .001)*linseg:a(0, .005, 1)*p5
endin
</CsInstruments>
<CsScore>
i 1 0 3600                           ; wait for an hour
</CsScore>
</CsoundSynthesizer>
