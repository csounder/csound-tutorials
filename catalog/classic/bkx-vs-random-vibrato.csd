<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-random-vibrato.csd: Virtual Sound: Random Vibrato
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; randivbr.orc

          instr     1
iamp      =         p4
ifrq      =         p5
kenv      linseg    0, p3/4, iamp, p3/2, iamp, p3/4, 0
kvibr     randi     p7, p6, -1
a1        oscili    kenv, ifrq*(1+kvibr), 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; randivbr.sco
f 1 0 4096 10 1
i 1 0 3 .854 440 8 .01  ; vibrato depth...
i 1 + 3 .854 440 8 .02  ; ...gets wider...
i 1 + 3 .854 440 8 .03  ; ...and...
i 1 + 3 .854 440 8 .04  ; ...wider
</CsScore>
</CsoundSynthesizer>
