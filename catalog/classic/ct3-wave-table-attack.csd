<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-wave-table-attack.csd: Waveshaping that Moves
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; WAVESHAPING
icps      =         cpsmidinn(p4)
iamp      =         256*p5/127
iscale    =         iamp*20
kamp      linseg    0, .01, iamp, .35, iamp-30, 5, 0
ktabmov   linseg    0, .01, 512, .35, 1024, 2, 1536, 5, 0
awtosc    oscil     kamp, icps, 1
asig      table     awtosc + 256 + ktabmov, 5, 0, 0, 1
aeg       linenr    iscale, .01, .5, .01
          outall    (asig * aeg)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 5 0 513 3 -1 1 0 0 3 0 -10.5 0 6
f 100 0 128 7 0 128 1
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
