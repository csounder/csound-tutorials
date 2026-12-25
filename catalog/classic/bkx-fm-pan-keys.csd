<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-fm-pan-keys.csd: FM with Pan
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

kgain     init      0.5                   ; controller 21, 0 to 1
kmodIndex =         10                    ; controller 22, 0 to 20
kmodIndex port      kmodIndex, .1
kpan      init      0.5                   ; controller 23, 0 to 1

kenv      linsegr   0, .01, iamp, 2, iamp* .5, 1, iamp*.2, .25, 0
kenv2     expon     30, .1, 1             ; Index of Modulation Envelope
afm       foscil    kenv*kgain, icps, 1, .5, kenv2+kmodIndex, 1

aleft     =         afm * (sqrt(1-kpan))  ; Pan Left
aright    =         afm * (sqrt(kpan))    ; Pan Right
          outs      aleft*.8, aright*.8
          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 7 -1 8192 1
f 3 0 8192 7 1 4096 1 0 -1 4096 -1
f 4 0 8192 21 1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
