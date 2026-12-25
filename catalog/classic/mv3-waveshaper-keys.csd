<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-waveshaper-keys.csd: Waveshaping on the Keyboard
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         512*p5/127
iscale    =         iamp * 30
kamp      linseg    0, .25, iamp, .25, iamp-100, 5, 0
awtosc    oscil     kamp, icps, 1
aout      table     awtosc + 512, 2
aeg       linenr    iscale, .01, .5, .01
          outall    (aout * aeg)/32768
          endin

          instr     2
icps      =         cpsmidinn(p4)
iamp      =         8192*p5/127
iscale    =         iamp * .5
k1        expseg    .01, .1, iamp, .03, iamp-1000, 5, .01
a1        oscili    k1, icps, 1
a1        tablei    a1, 3
aeg       linenr    iscale, .01, .5, .01
          outall    (a1 * aeg)/32768
          endin

          instr     3
icps      =         cpsmidinn(p4)
iamp      =         256*p5/127
iscale    =         iamp*20
kamp      linseg    0, .01, iamp, .35, iamp-30, 5, 0
ktabmov   linseg    0, .01, 512, .35, 1024, 2, 1536, 5, 0
awtosc    oscil     kamp, icps, 1
aout      table     awtosc + 256 + ktabmov, 4, 0, 0, 1
aeg       linenr    iscale, .01, .5, .01
          outall    (aout * aeg)/32768
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 1025 13 1 1 6 4 2 3
f 3 0 8193 13 1 1 0 5 -2 -3 0 8 -9 0 2 0 -3 0 2
f 4 0 513 3 -1 1 0 0 3 0 -10.5 0 6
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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85
</CsScore>
</CsoundSynthesizer>
