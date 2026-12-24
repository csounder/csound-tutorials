<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-moog-keys.csd: Moog Filter, Two Knobs
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisin     ftgen     1, 0, 16384, 10, 1

          instr     1
; Scale the amplitude to 32768.
iscale    =         0dbfs
iamp      =         0dbfs*p5/127
icps      =         cpsmidinn(p4)
kfiltfrq  init      4071.18  ; controller 1, 80 to 8000
kfiltres  init      0.49811  ; controller 2, .1 to .89
kfrqmod   madsr     .1, .3, .5, .2
kampenv   madsr     .01, .2, .6, .5
aosc      vco       kampenv, icps, 1
afilt     moogvcf   aosc, 100+kfiltfrq*kfrqmod, kfiltres, iscale
          outall    (afilt*iamp)*.79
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
