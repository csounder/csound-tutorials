<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-reverse-live.csd: Backward While You Speak
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig1     diskin2   "fox.wav", 1, 0, 1   ; the live input
awp       phasor    sr/ftlen(1)          ; just a sample counter
          tablew    asig1/5, awp, 1, 1   ; write to the table

atb       tablei    1-awp, 1, 1, 0, 1    ; read in reverse
aen       tablei    awp*2, 2, 1, 0, 1    ; windowing/enveloping

atb2      tablei    1-awp, 1, 1, 0.5, 1  ; this is a second tap
aen2      tablei    awp*2, 2, 1, 0.5, 1  ; used in crossfading
          outall    (atb*aen+atb2*aen2)*4.3
          endin
</CsInstruments>
<CsScore>
f 1 0 32768 7 0 32768 0
f 2 0 1024 9 0.5 1 0
i 1 0 30
</CsScore>
</CsoundSynthesizer>
