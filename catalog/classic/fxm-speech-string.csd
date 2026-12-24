<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-speech-string.csd: Speech Plucks a String
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; repluck.orc
; Initialize the global variables.

; Instrument #1.
          instr     1
iplk      =         0.75
kamp      =         30000
icps      =         220
kpick     =         0.75
krefl     =         0.5
axcite    diskin    "sp_hamlet.aif", 1
axcite    =         axcite*32768

apluck    repluck   iplk, kamp, icps, kpick, krefl, axcite

          outall    apluck/32768
          endin

; repluck.orc
</CsInstruments>
<CsScore>
; repluck.sco
; Table #1, a sine wave.
f 1 0 16384 10 1

; Play Instrument #1 for two seconds.
i 1 0 20
e
; repluck.sco
</CsScore>
</CsoundSynthesizer>
