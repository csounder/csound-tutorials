<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
sr     = 44100
ksmps  = 32
nchnls = 2
0dbfs  = 1

instr 1                              ; p4 is the key, p5 is how hard
kbig   chnget "growl"                ; Growl, 0, 1, .4
kspd   chnget "wobble"               ; Wobble, .25, 8, 2
kbig   portk kbig, .03
icps   = cpsmidinn(p4)*.25
kwob   = 1-kbig*(.5+.5*cos(6.2832*phasor:k(kspd)))
asig   = vco2(.4, icps)+vco2(.3, icps*1.007)+poscil(.3, icps)
asig   moogladder tanh(asig*(1+3*kbig)), 90+3500*kwob*kbig+200, .5
       outall tanh(asig)*.45*linsegr:a(0, .006, 1, .15, 0)*p5/127
endin
</CsInstruments>
<CsScore>
f 0 36000
</CsScore>
</CsoundSynthesizer>
