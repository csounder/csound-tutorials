<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-distortion.csd: VMCI: Distortion with Moving Tables
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkdist    init      1.2
gkcut     init      90
gkres     init      6
gkswamp   init      1.5
gkswfr    init      0.3
gkfam     init      12
gkffr     init      0.2
gktab     init      871

ga1       init      0

          instr     30   ; the sliders of VMCI Plus
kdist     init      1.2  ; Distortion, 0.1 to 5
kcut      init      90   ; Filter cutoff (key number), 30 to 120
kres      init      6    ; Resonance, 1 to 30
kswamp    init      1.5  ; Amount of the distortion sweep, 0 to 8
kswfr     init      0.3  ; Speed of the distortion sweep (Hz), 0.1 to 10
kfam      init      12   ; Amount of the filter sweep (semitones), 0 to 36
kffr      init      0.2  ; Speed of the filter sweep (Hz), 0.03 to 20
ktab      init      871  ; Distortion table, 870 to 878
gkdist    =         kdist
gkcut     =         kcut
gkres     =         kres
gkswamp   =         kswamp
gkswfr    =         kswfr
gkfam     =         kfam
gkffr     =         kffr
gktab     =         ktab
          endin

          instr     1    ; every note adds a sine, and one table bends them all together
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * .4
k2        linsegr   0, .15, 1, 6, .15, 1, .15, .4, 0
a1        oscili    k2*iamp, icps, 1
ga1       =         ga1 + a1
          endin

          instr     2    ; the distortion, the sweeps and the resonant filter
kosc      oscili    gkswamp, gkswfr, 879
kosc      tonek     gkdist + kosc, 5
aosc      interp    kosc
amod      tableikt  ga1*aosc*.5, int(gktab), 1, .5, 0
kfilt     oscili    gkfam, gkffr, 879
kfilt     =         cpsmidinn(gkcut + kfilt - 12)
kfilt     limit     kfilt, 30, 14000
kfilt     tonek     kfilt, 5
afl       rezzy     amod, kfilt, gkres
afl       =         tanh(afl * .1) * .5
adel      delay     afl, .3
          outs      afl*18, adel*18
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 870 0 4097 9 .5 1 90  ; sigmoid
f 871 0 4097 8 8 2032 1 32 -1 2032 -8  ; cubic spline 1
f 872 0 4097 8 0.3 1024 1 2048 -1 1024 -0.3  ; cubic sline 2
f 873 0 4097 8 0 256 1 3584 -1 256 0  ; cubic spline 3
f 874 0 4097 8 -1 512 1 512 -1 2048 -1 512 1 512 -1
f 875 0 4097 8 -1 512 1 512 -1 2048 1 512 -1 512 1
f 876 0 4097 8 -1 512 6 512 -4 2048 1 512 -1 512 1
f 877 0 4097 8 7 128 8 128 6 128 7 128 5 128 6 128 4 128 5 128 3 128 4 128 2 128 3 128 1 128 2 128 0
    128 1 128 0 128 -1 128 0 128 -2 128 -1 128 -3 128 -2 128 -4 128 -3 128 -5 128 -4 128 -6 128 -5
    128 -7 128 -6 128 -8 128 -7
f 878 0 4097 8 12 128 8 128 6 128 7 128 5 128 6 128 4 128 5 128 3 128 4 128 2 128 11 128 1 128 2 128
    0 128 6 128 0 128 -6 128 0 128 -2 128 -1 128 -3 128 -2 128 -4 128 -3 128 -5 128 -4 128 -6 128 -5
    128 -7 128 -13 128 -8 128 -12
f 879 0 1024 19 1 1 0 1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0  3  60 90
i 1  3  3  67 80
i 1  6  4  55 95
i 1  10 3  64 85
i 1  13 3  72 75
i 1  13 6  48 95
i 30 0  21
i 2  0  21
e
</CsScore>
</CsoundSynthesizer>
