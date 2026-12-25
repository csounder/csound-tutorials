<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-fm-pad-keys.csd: Slow FM Pad
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
inote     =         cpsmidinn(p4)
iamp      =         10000*p5/127
kamp      linenr    iamp, .2, 2, .01

aop1      foscil    kamp, 1, inote, inote, 2, 4
aop2      foscil    kamp, 1, inote+2, inote+2, 2, 4
aop3      foscil    kamp, 1, inote-2, inote-2, 2, 4

aouf      =         aop1 + aop2 + aop3
kfrs      oscil     200, .2, 3
kfr       =         kfrs + 500
aoul      tone      aouf, kfr
aour      reson     aouf, kfr*4, 100

aout      =         (aour/3 + aoul)/60

          outs      aout/148945, aout/148945
          endin

          instr     2
inote     =         cpsmidinn(p4)
kamp      line      1000, .5, 0

aop1      foscil    10*kamp, 1, inote, inote, 1, 4
afil      tone      aop1, kamp

aout      =         afil
iamp      =         1*p5/127
kamp      linenr    iamp, 0, .5, .01
          outs      (kamp*aout)/148945, (kamp*aout)/148945
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 7 1 4096 0
f 2 0 4096 7 0 512 1 512 0 512 1 1024 -1 512 0 512 -1 512 0
f 3 0 4096 10 1
f 4 0 4096 7 -.5 96 .5 4000 -.5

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
</CsScore>
</CsoundSynthesizer>
