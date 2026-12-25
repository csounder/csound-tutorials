<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-moog-three-knobs.csd: Moog Filter with Three Knobs
; Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     1, 0, 16384, 10, 1

; turn default MIDI routing off

; route note events on channel 1 to instr 1

; Define MIDI controllers

          instr     1
iscale    =         0dbfs
iamp      =         0dbfs*p5/127
icps      =         cpsmidinn(p4)

kvol      init      0.5    ; controller 21, 0 to 1

kfiltfrq  init      4000   ; controller 22, 0 to 8000
kfiltres  init      0.475  ; controller 23, .2 to .75

kfrqmod   madsr     .001, .3, .5, .6
kampenv   madsr     .01, .2, .6, .5

aosc      vco       kampenv, icps, 1
afilt     moogvcf   aosc, 100+(kfiltfrq*kfrqmod), kfiltres, iscale

          outall    afilt*(iamp*kvol)
          endin
</CsInstruments>
<CsScore>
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
