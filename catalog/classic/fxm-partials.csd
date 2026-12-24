<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-partials.csd: Follow the Partials
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ain       diskin2   "beats.wav", 1, 0, 1
fs1, fsi2 pvsifd    ain, 2048, 512, 1         ; pvsifd analysis
fst       partials  fs1, fsi2, .1, 1, 3, 500  ; partial tracking
aout      resyn     fst, 1, 1.5, 500, 1       ; resynthesis (up a 5th)
          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
; sine
f 1 0 4096 10 1

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
