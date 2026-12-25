<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-reverb-inside.csd: Virtual Sound: Why the Reverb Stops
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; reverb1.orc

          instr     1
ifrq      =         cpspch(p5)
iamp      =         ampdb(p4)
kenv      linseg    0, .01, iamp, .1, 0, p3-.11, 0  ; triangle envelope
a1        oscili    kenv, ifrq, 1                   ; direct sound
ar        reverb    a1, 3                           ; 3 seconds reverberation time
          outall    (a1+ar)/32768                   ; direct + reverb sound
          endin
</CsInstruments>
<CsScore>
; reverb1.sco
f 1 0 4096 10 1
i 1 0 1 80 8
i 1 + . .  8.04
i 1 + . .  8.07
i 1 + . .  9
</CsScore>
</CsoundSynthesizer>
