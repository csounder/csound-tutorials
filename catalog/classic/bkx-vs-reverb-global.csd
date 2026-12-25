<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-reverb-global.csd: Virtual Sound: A Global Reverb
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; reverb2.orc

garev     init      0

          instr     1
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4)
kenv      linseg    0, .01, iamp, .1, 0, p3-.11, 0  ; envelope
a1        oscili    kenv, ifrq, 1                   ; signal to be reverberated
garev     =         garev+a1                        ; turn audio var to global var
          outall    a1/32768                        ; output (only direct sound)
          endin

          instr     99
arev      reverb    garev, 3
          outall    arev/32768                      ; output (only reverb sound)
garev     =         0                               ; clear garev, to avoid accumulation
          endin
</CsInstruments>
<CsScore>
; reverb2.sco
f 1 0 4096 10 1
i 1  0 1  80 8
i 1  + .  .  8.04
i 1  + .  .  8.07
i 1  + .  .  9
i 99 0 10
</CsScore>
</CsoundSynthesizer>
