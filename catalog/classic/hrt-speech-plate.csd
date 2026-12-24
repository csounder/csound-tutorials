<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-speech-plate.csd: Speech in a Tube
; Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kst       line      .2, p3, 2     ; vary loopstartpoint
aout      flooper2  .8, 1, 0, kst, 0.05, p5, 0, 2

afreq1    line      100, p3, 2000
afreq2    line      1200, p3, p4  ; vary second frequency in the score
kcutoff1  =         3000
kcutoff2  =         1500
kfeedback1 =         0.25         ; the sum of the two feedback
kfeedback2 =         0.25         ; values should not exceed 0.5
asig      wguide2   aout, afreq1, afreq2, kcutoff1, kcutoff2, kfeedback1, kfeedback2
asig      dcblock2  asig          ; get rid of DC
          outs      asig*.46, asig*.46

          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "hellorcb22.aif" 0 0 0
f 2 0 0 1 "beats22.wav" 0 0 0
f 3 0 0 1 "fox22.wav" 0 0 0
f 4 0 0 1 "Seashore22.wav" 0 0 0

i 1 0 8 1200 1  ; freqency of afreq2 remains the same
i 1 9 8 100  4  ; freqency of afreq2 gets lower

;  i 1   0   $INF

e
</CsScore>
</CsoundSynthesizer>
