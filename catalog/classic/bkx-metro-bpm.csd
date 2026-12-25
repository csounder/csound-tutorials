<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-metro-bpm.csd: A Metronome in Beats per Minute
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kpch      random    1, 20              ; produce values at k-rate
kbpm      line      840, p3, 60
; ktrig   metrobpm    kbpm, 0 ; bpm, trig or gate - 0 = pure trigger, 1 = always on, .5 square
; metro bpm rate, phase, gate
kgate     line      .01, p3, .8
ktrig     metrobpm  kbpm, 0, kgate     ; bpm, trig or gate - 0 = pure trigger, 1 = always on, .5 square
kval      samphold  kpch, ktrig        ; change value whenever ktrig = 1
asig      buzz      .01, 220, kval, 1  ; harmonics
          outs      (asig*ktrig)*85, (asig*ktrig)*85

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; sine

i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
