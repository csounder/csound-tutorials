<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-grains-strings.csd: VMCI: Grains Play Two Strings
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkrate    init      1
gkrep     init      2
gkspeed   init      1
gkdur     init      0.5
gkatt     init      0.3
gkdec     init      0.3
gkrev     init      0.02
gkrpit    init      0
gkrdur    init      0
gkphase   init      0.05
gkrph     init      0
gkharm    init      0
gkwg      init      12
gkper     init      0.5
gkfb      init      0.9
gkcutw    init      9000
gkexc     init      2000

gkoct     init      0
gkdev     init      1
gkglis    init      0
ga1       init      0
ga2       init      0

          instr     30    ; the sliders of VMCI Plus
krate     init      1     ; Playback rate (place in the scale table), 0 to 13.5
krep      init      2     ; Grains per second (power of 2), 0.5 to 5
kspeed    init      1     ; Speed through the sound, 0 to 2
kdur      init      0.5   ; Length of a grain (s), 0.01 to 2
katt      init      0.3   ; Attack of a grain, 0.07 to 1
kdec      init      0.3   ; Decay of a grain, 0.07 to 1
krev      init      0.02  ; Reverb, 0 to 0.12
krpit     init      0     ; Random pitch (octaves), 0 to 2
krdur     init      0     ; Random length, 0 to 3
kphase    init      0.05  ; Distance between left and right, 0 to 0.2
krph      init      0     ; Random place, 0 to 0.5
kharm     init      0     ; Random harmonics, 0 to 8.5
kwg       init      12    ; Range of the random harmonics, 0 to 32.5
kper      init      0.5   ; Time of one note (s), 0.1 to 4
kfb       init      0.9   ; Feedback, 0 to 0.98
kcutw     init      9000  ; Filter of the string (Hz), 300 to 20000
kexc      init      2000  ; Filter of the grains (Hz), 100 to 10000
gkrate    =         krate
gkrep     =         krep
gkspeed   =         kspeed
gkdur     =         kdur
gkatt     =         katt
gkdec     =         kdec
gkrev     =         krev
gkrpit    =         krpit
gkrdur    =         krdur
gkphase   =         kphase
gkrph     =         krph
gkharm    =         kharm
gkwg      =         kwg
gkper     =         kper
gkfb      =         kfb
gkcutw    =         kcutw
gkexc     =         kexc
          endin

          instr     1     ; one cloud of grains for each key
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * .2
ilen      =         nsamp(1)
imemlen   =         ftlen(1)
ilnDmem   =         ilen / imemlen
ifsr      =         ftsr(1) / sr
isrDmem   =         sr / imemlen
isrDdur   =         ftsr(1) / ilen
krh1      linrand   gkharm
krh2      linrand   gkharm
krh1      table     krh1, 102
krh2      table     krh2, 102
kform     table     gkrate, 151
kform     =         icps / 261.6256 * kform * isrDmem * ifsr
krp1      trirand   gkrpit
krp2      trirand   gkrpit
kform1    =         kform * powoftwo(krp1) * krh1
kform2    =         kform * powoftwo(krp2) * krh2
kfund     =         powoftwo(gkrep)
krndph    linrand   gkrph
kph1      phasor    gkspeed * isrDdur
kph2      phasor    gkspeed * isrDdur, i(gkphase)
kph1      wrap      (kph1 + krndph) * ilnDmem, 0, ilnDmem
kph2      wrap      (kph2 + krndph) * ilnDmem, 0, ilnDmem
krndd     linrand   gkrdur
kdur      =         (1 + krndd) * gkdur
kamp      linenr    iamp, .01, .1, .03
a1        fof2      kamp, kfund, kform1, gkoct, 0, kdur*gkatt, kdur, kdur*gkdec, 100, 1, 101, 3600, kph1, gkglis
a2        fof2      kamp, kfund*gkdev, kform2, gkoct, 0, kdur*gkatt, kdur, kdur*gkdec, 100, 1, 101, 3600, kph2, gkglis
ga1       =         ga1 + a1
ga2       =         ga2 + a2
          endin

          instr     100   ; the grains excite two waveguides that jump between the harmonics of a low tone
kx1       randh     gkwg, 1/gkper
kx2       randh     gkwg, 1/gkper, .12345
kc1       table     abs(kx1), 150
kc2       table     abs(kx2), 150
kc1       tonek     kc1, 13
kc2       tonek     kc2, 13
acps1     interp    kc1 * 30.5
acps2     interp    kc2 * 30.5
a1        butterlp  ga1, gkexc
a2        butterlp  ga2, gkexc
a1        wguide1   a1, acps1, gkcutw, gkfb
a2        wguide1   a2, acps2, gkcutw, gkfb
arev      tonex     (a1 + a2) * gkrev, 8000, 2
arev      reverb2   arev, 9, .05
          outs      (a1 + arev)*2.3, (a2 + arev)*2.3
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 262144 1 "fox.wav" 0 0 1
f 101 0 8192 19 .5 1 270 1  ; the slope of the grains
f 102 0 32 -2 1 1.25 1.5 1.75 2 2.5 3 3.5 4  ; ratios for the random harmonics
f 151 0 32 -2 .5 1 .625 .75 .875 1 1.125 1.25 1.375 1.5 1.625 1.75 1.875 2  ; playback rates
f 150 0 64 -2 2 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31
    32
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1   0  3  60 90
i 1   3  3  67 80
i 1   6  4  55 95
i 1   10 3  64 85
i 1   13 3  72 75
i 1   13 6  48 95
i 30  0  24
i 100 0  24
e
</CsScore>
</CsoundSynthesizer>
