<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-resony.csd: VMCI: A Voice through a Bank of Resonances
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkcf      init      500
gkbw      init      12
gksep     init      2
gkvol     init      0.4

          instr     30   ; the sliders of VMCI Plus
kcf       init      500  ; Center of the lowest filter (Hz), 100 to 5000
kbw       init      12   ; Bandwidth (Hz), 0.2 to 40
ksep      init      2    ; Range of the filters (octaves), 0 to 8
kvol      init      0.4  ; Volume, 0.01 to 1
gkcf      =         kcf
gkbw      =         kbw
gksep     =         ksep
gkvol     =         kvol
          endin

          instr     1    ; a voice at the pitch of the key, through a bank of eight filters
icps      =         cpsmidinn(p4) / 261.6256
iamp      =         p5 / 127
a1        loscil    iamp, icps, 1, 1, 1
a2        resony    a1, gkcf*icps, gkbw, 8, gksep, 0, 2
a2        balance   a2, a1
kenv      linsegr   0, .01, 1, .2, 0
aL        =         a2 * kenv * gkvol
          outs      aL, aL
          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "sing.wav" 0 0 1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0  3  60 90
i 1  3  3  67 80
i 1  6  4  55 95
i 1  10 3  64 85
i 1  13 3  72 75
i 1  13 6  48 95
i 30 0  20
e
</CsScore>
</CsoundSynthesizer>
