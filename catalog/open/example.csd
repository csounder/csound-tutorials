<Cabbage>
form caption("Breathing Lead") size(420, 180), colour(30, 30, 40)
rslider bounds(10, 40, 80, 80) channel("cutoff") range(200, 9000, 1400, 0.5, 1) text("Cutoff")
rslider bounds(100, 40, 80, 80) channel("breath") range(0, 1, 0.25, 1, 0.01) text("Breath")
rslider bounds(190, 40, 80, 80) channel("detune") range(0, 25, 8, 1, 0.1) text("Detune")
rslider bounds(280, 40, 80, 80) channel("space") range(0, 1, 0.3, 1, 0.01) text("Space")
</Cabbage>
<CsoundSynthesizer>
<CsOptions>
-odac -+rtmidi=NULL -M0
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gaSpace init 0

instr 1
  icps  cpsmidi
  iamp  ampmidi 0.3
  kcut  chnget "cutoff"
  kair  chnget "breath"
  kdet  chnget "detune"
  kspc  chnget "space"
  kenv  madsr 0.03, 0.4, 0.6, 0.35
  klfo  lfo 0.004, 5.2
  a1    vco2 iamp, icps*(1+klfo)
  a2    vco2 iamp, icps*(1+klfo)*cent(kdet), 2, 0.4
  aair  pinkish iamp*kair*3
  aair  butterbp aair, icps*4, icps
  amix  =  (a1+a2)*0.5 + aair
  aflt  moogladder amix, kcut*(0.3+kenv), 0.35
  aout  =  aflt*kenv
        outs aout, aout
gaSpace = gaSpace + aout*kspc
endin

instr 99
  aL, aR reverbsc gaSpace, gaSpace, 0.85, 9000
  outs aL, aR
  gaSpace = 0
endin

</CsInstruments>
<CsScore>
i 99 0 z
</CsScore>
</CsoundSynthesizer>
