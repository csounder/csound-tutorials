<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-loop-into-voice.csd: A Voice Turns into a Drum Loop
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig1, asig3 diskin2   "hamlet-stereo.aif", 1, 0, 1
asig2, asig4 diskin2   "110Jazzy.wav"

fsig1     pvsanal   asig1, 4096, 1024, 4096, 0
fsig2     pvsanal   asig2, 4096, 1024, 4096, 0
kcross    line      .7, p3, 1  ; progressive cross-synthesis
fcross    pvscross  fsig1, fsig2, 1-kcross, kcross

across    pvsynth   fcross
          outs      across*.73, across*.73
          endin
</CsInstruments>
<CsScore>
i 1 0 6

e
</CsScore>
</CsoundSynthesizer>
