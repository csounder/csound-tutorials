<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smaragdis-eflw.csd: Envelope Follower
; Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
k1        line      0, p3, 30000
a1        oscil     k1, 1/1.3113, 2
; a1  oscil k1, 1000, 3
ak1       follow    a1, .02
ak1       tone      ak1, 10
a2        oscil     ak1, 1000, 3
          outall    a2/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 32768 1 "dl_break1.aif" 0 1 1
f 3 0 1024 7 -.5 24 .5 1000 -.5

i 1 0 2
</CsScore>
</CsoundSynthesizer>
