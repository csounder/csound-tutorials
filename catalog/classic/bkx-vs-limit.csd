<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-limit.csd: Virtual Sound: Clip and Restore
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; limit.orc

          instr     1
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4)
kenv      linseg    0, .01, iamp, p3-.01, 0  ; generate a triangle envelope...
a1        oscil     kenv, ifrq, 1            ; ...and apply it to some periodic signal
krms      rms       a1                       ; get the rms power of that signal...
a2        limit     a1, -p6, p6              ; ...and limit it between -p6 and +p6
a3        gain      a2, krms                 ; scale the result... ;...to match the initial amplitude level
          outall    a3/32768
          endin
</CsInstruments>
<CsScore>
; limit.sco
f 1 0 4096 10 1 .5 .4 .3 .2 .1
; instr act dur dB pch limit
i 1     0   .9  90 8   30000
i 1     1   .   .  .   20000
i 1     2   .   .  .   10000
i 1     3   .   .  .   5000
i 1     4   .   .  .   1000
</CsScore>
</CsoundSynthesizer>
