<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-fm-pan.csd: FM with a Knob for the Index
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                  ; FM pan

icps      =         cpsmidinn(p4)
iamp      =         .394*p5/127
kctrl     =         10.0787                            ; controller 2, 0 to 20
kctrl     port      kctrl, .1
kpan      init      0.503937                           ; controller 3, 0 to 1
kenv      linsegr   0, .01, iamp, 2, iamp* .5, 1, iamp*.2, .25, 0
kenv2     expon     19, 2, 1                           ; Index of Modulation Envelope
afm       foscil    kenv, icps, 1, .5, kenv2+kctrl, 1  ; Generates Sound

aleft     =         afm * (sqrt(1-kpan))               ; Pan Left
aright    =         afm * (sqrt(kpan))                 ; Pan Right
          outs      aleft, aright                      ; Outs the Signals

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1  ; GEN10
f 2 0 8192 7 -1 8192 1  ; GEN7
f 3 0 8192 7 1 4096 1 0 -1 4096 -1  ; GEN7
f 4 0 8192 21 1  ; GEN21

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
