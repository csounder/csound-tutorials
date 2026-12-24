<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-pitch-follower.csd: A Sine that Follows You
; Victor Lazzarini. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Example by Victor Lazzarini 2007

          instr     1
a1        diskin2   "fox.wav", 1, 0, 1  ; the live input
kf, ka    ptrack    a1, 512             ; pitch track with winsize=1024
kcps      port      kf, 0.01            ; smooth freq
kamp      port      ka, 0.01            ; smooth amp

; drive an oscillator
aout      oscili    ampdb(kamp)*0dbfs, kcps, 1

          outall    aout
          endin
</CsInstruments>
<CsScore>
; simple sine wave
f 1 0 4096 10 1

i 1 0 36
e
</CsScore>
</CsoundSynthesizer>
