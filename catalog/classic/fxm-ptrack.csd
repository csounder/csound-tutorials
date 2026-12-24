<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-ptrack.csd: Three Window Sizes for ptrack
; Victor Lazzarini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
a1        diskin2   "fox.wav", 1, 0, 1          ; the live input
kf, ka    ptrack    a1, p4                      ; pitch track with winsize=p5
kcps      port      kf, 0.01                    ; smooth freq
kamp      port      ka, 0.01                    ; smooth amp
aout      poscil    ampdb(kamp)*0dbfs, kcps, 1  ; drive an oscillator
          outall    aout
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

i 1 0  5 128
i 1 5  5 512
i 1 10 5 1024
</CsScore>
</CsoundSynthesizer>
