<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-wobble-bass-keys.csd: Wobble Bass for the Keyboard
; Thorin Kerr and Rory Walsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; ported to the Csound list by Thorin Kerr.
; Ported to Cabbage on the 18th of March, 2016

gi_cubicb ftgen     0, 0, 512, 8, 0, 128, 1, 128, 0, 256, 0
gi_cosine ftgen     0, 0, 16384, 11, 1, 1
giFilterEnv ftgen     98, 0, 1024, 27, 0, 0, 100, 1, 500, .5, 800, .5, 1024, 0
gkActivateRMS init      0

          instr     1
gkActivateRMS =         1
kWobble   init      0   ; ychan0

kWobbleAmp init      0  ; xchan0
; printk2 kWobbleAmp

kwobbler  =         oscil3(kWobbleAmp, kWobble, 1) + 0.5

ares1     gbuzz     (p5/127*0dbfs), cpsmidinn(p4) + (jspline:k(1.7, 0.2, 7.7)*1), 8, 1, kwobbler, gi_cosine
ares2     gbuzz     (p5/127*0dbfs), (cpsmidinn(p4)/2) + (jspline:k(1.5, 2.5, 3)*1), 8, 2, kwobbler, gi_cosine

ares3     distort   ares1, (kwobbler + 0.1) * 2.3, gi_cubicb

ares      =         ((ares1 + (ares2 * 2) + ares3))/3

; adeclick linseg 0, 0.002, 1, p3-0.005, 1, 0.003, 0
; ares = ares * adeclick

kEnv      madsr     0.01, 0.2, 0.6, 0.01

ares      =         ares*1
          outs      (ares*kEnv)*.45, (ares*kEnv)*.45

kRel      release
gkActivateRMS =         kRel==1 ? 0 : 1

          endin
</CsInstruments>
<CsScore>
f 99 0 2 2 -80 1
f 1 0 4096 10 1
f 2 0 4096 10 1 .4 .5
f 3 0 4096 10 0 1 1 1 1 .4 .5
f 4 0 4096 10 1 .5
f 5 0 4096 5 0.01 1 1 4095 0.01
f 6 0 4096 10 1
f 7 0 4096 7 0 2040 .2 20 1 1024 .4 100 0
f 8 0 4096 10 1 .1 .1 1 .4 .5
f 9 0 4096 10 1 1 1 1 .4 .5 1 .4 .5
f 10 0 4096 10 1 1 1 1 1 .4 .5 .4 .5
; causes Csound to run for about 7000 years...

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
