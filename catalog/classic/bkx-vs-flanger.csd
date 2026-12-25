<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-flanger.csd: Virtual Sound: Flanger with Feedback
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; feedback.orc

ga1       init      0

          instr     1         ; instr 1 generates a plucked sound (see chap.16)
ifrq      =         cpspch(p5)
iamp      =         ampdbfs(p4)
ga1       pluck     iamp, ifrq, ifrq, 0, 1
          endin

          instr     2
kamp      linseg    0, .002, 1, p3-.004, 1, .002, 0
irate     =         p4        ; oscillator frequency for flanging effect
idepth    =         p5/10000  ; amount of flange shift
ifeed     =         p6        ; feedback level
ideloff   =         p7/10000  ; fixed delay
adel1     init      0

; the input signal gets delayed, the delay being modulated at a rate of .001
; seconds. The direct signal is mixed with the delayed, and the result
; is fed back into the feedback loop

asig1     =         ga1 + ifeed*adel1
aosc1     oscil     idepth, irate, 1
aosc1     =         aosc1+idepth+ideloff/2
atemp     delayr    2*idepth+ideloff
adel1     deltapi   aosc1
          delayw    asig1
          outall    ga1+adel1
ga1       =         0
          endin
</CsInstruments>
<CsScore>
; feedback.sco
f 1 0 4096 10 1
; ins act dur dB  pitch
i 1   0   .5  -10 8  ; two arpeggiato major chords
i 1   +   .   .   8.04
i 1   +   .   .   8.07
i 1   +   .   .   9
i 1   +   .   .   8
i 1   +   .   .   8.04
i 1   +   .   .   8.07
i 1   +   .   .   9
; ins act dur rate depth feedb deloff
i 2   0   5   .5   10    .5    10
s  ; end section

i 1 0 .5 -10 8
i 1 + .  .   8.04
i 1 + .  .   8.07
i 1 + .  .   9
i 1 + .  .   8
i 1 + .  .   8.04
i 1 + .  .   8.07
i 1 + .  .   9
; ins act dur rate depth feedb deloff
i 2   0   5   .5   10    .8    20
</CsScore>
</CsoundSynthesizer>
