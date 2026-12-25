<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-oscillator.csd: VMCI: One Oscillator, Twelve Vibratos
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkatt     init      0.02
gkdec     init      0.3
gklev     init      0.4
gkvamp    init      0.03
gkvfr     init      5
gkvtab    init      850
gkdlev    init      0.4
gkdfb     init      0.5
gkdtim    init      300

gaout     init      0
gadel     init      0

          instr     30    ; the sliders of VMCI Plus
katt      init      0.02  ; Attack (s), 0.003 to 1.5
kdec      init      0.3   ; Decay (s), 0.05 to 1
klev      init      0.4   ; Level after the decay, 0.05 to 1
kvamp     init      0.03  ; Vibrato (octaves), 0 to 1
kvfr      init      5     ; Vibrato (Hz), 0.1 to 8
kvtab     init      850   ; Vibrato table, 850 to 861
kdlev     init      0.4   ; Delay, 0 to 1
kdfb      init      0.5   ; Delay feedback, 0 to 0.95
kdtim     init      300   ; Delay time (ms), 10 to 1000
gkatt     =         katt
gkdec     =         kdec
gklev     =         klev
gkvamp    =         kvamp
gkvfr     =         kvfr
gkvtab    =         kvtab
gkdlev    =         kdlev
gkdfb     =         kdfb
gkdtim    =         kdtim
          endin

          instr     1     ; one oscillator: the key chooses the waveform, and a table shapes the vibrato
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * .3
kenv      linenr    iamp, 0, .3, .03
aenv      expsega   .01, i(gkatt), 1, i(gkdec), i(gklev), 6, .01
ifn       table     p4, 916
kvib      oscili    gkvamp, gkvfr, i(gkvtab)
a1        oscili    kenv*aenv, icps*powoftwo(kvib), ifn
gaout     =         gaout + a1
gadel     =         gadel + a1*gkdlev
          endin

          instr     2     ; the delay
a1        init      0
a1        vdelay    gadel + a1*gkdfb, gkdtim, 1200
          outs      (gaout + a1)*2.4, (gaout + a1)*2.4
gaout     =         0
gadel     =         0
          endin
</CsInstruments>
<CsScore>
f 850 0 513 10 1
f 851 0 513 7 1 511 -1
f 852 0 513 7 -1 511 1
f 853 0 513 7 0 128 1 256 -1 128 0
f 854 0 513 7 1 256 -1 255 0
f 855 0 513 7 0 170 0 0 1 170 1 0 -1 170 -1 0 0
f 856 0 513 7 0 128 0 0 1 128 1 0 0 128 0 0 -1 128 -1 0 0
f 857 0 513 7 1 128 1 0 0 128 0 0 -1 128 -1 0 0 128 0
f 858 0 513 7 -1 128 -1 0 0 128 0 0 1 128 1 0 0 128 0
f 859 0 513 7 0 128 0 0 5 128 5 0 7 128 7 0 12 128 12
f 860 0 513 7 12 128 12 0 5 128 5 0 7 128 7 0 0 128 0
f 861 0 513 7 -1 90 -1 38 0 90 0 38 1 90 1 38 0 90 0 38 -1
f 994 0 1024 10 1 0 .5 0 0 0 0 .1 0 .1 0 .1 0 .1 0 .1 0 .05 0 .05 0 .05 0 .05 0 0 0 0 0 .1 0 .1 0 0
    0 .1 0 .1 0 0 0 0 0 .1 0 .1
f 995 0 1024 10 1 0 .5 0 0 0 0 .1 0 .1 0 .1 0 .1 0 .1 0 .05 0 .05
f 999 0 1024 10 1 0 .2 0 0 0 0 .1 0 .05
f 916 0 128 -17 0 994 60 995 79 999
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0  3  60 90
i 1  3  3  67 80
i 1  6  4  55 95
i 1  10 3  64 85
i 1  13 3  72 75
i 1  13 6  48 95
i 30 0  24
i 2  0  24
e
</CsScore>
</CsoundSynthesizer>
