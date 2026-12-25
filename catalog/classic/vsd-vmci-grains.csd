<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vmci-grains.csd: VMCI: Clouds of Grains for the Keyboard
; Gabriel Maldonado. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkrate    init      1
gkrep     init      3
gkspeed   init      1
gkglis    init      0
gkdur     init      0.5
gkatt     init      0.3
gkdec     init      0.3
gkrev     init      0.02
gkrpit    init      0
gkrdur    init      0
gkphase   init      0.05
gkrph     init      0
gkoct     init      0
gkharm    init      0
gkdev     init      1

ga1       init      0
ga2       init      0

          instr     30    ; the sliders of VMCI Plus
krate     init      1     ; Playback rate (place in the scale table), 0 to 13.5
krep      init      3     ; Grains per second (power of 2), 0.5 to 5
kspeed    init      1     ; Speed through the sound, 0 to 2
kglis     init      0     ; Glissando of a grain (octaves), 0 to 1
kdur      init      0.5   ; Length of a grain (s), 0.01 to 2
katt      init      0.3   ; Attack of a grain, 0.07 to 1
kdec      init      0.3   ; Decay of a grain, 0.07 to 1
krev      init      0.02  ; Reverb, 0 to 0.12
krpit     init      0     ; Random pitch (octaves), 0 to 2
krdur     init      0     ; Random length, 0 to 3
kphase    init      0.05  ; Distance between left and right, 0 to 0.2
krph      init      0     ; Random place, 0 to 0.5
koct      init      0     ; Octaviation, 0 to 3
kharm     init      0     ; Random harmonics, 0 to 8.5
kdev      init      1     ; Rate of the right side, 1 to 1.5
gkrate    =         krate
gkrep     =         krep
gkspeed   =         kspeed
gkglis    =         kglis
gkdur     =         kdur
gkatt     =         katt
gkdec     =         kdec
gkrev     =         krev
gkrpit    =         krpit
gkrdur    =         krdur
gkphase   =         kphase
gkrph     =         krph
gkoct     =         koct
gkharm    =         kharm
gkdev     =         kdev
          endin

          instr     1     ; one cloud of grains for each key
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * .25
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

          instr     100   ; the output with the reverb
arev      tonex     (ga1 + ga2) * gkrev, 3200, 3
arev      reverb2   arev, 9, .05
          outs      (ga1 + arev)*3, (ga2 + arev)*3
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 262144 1 "fox.wav" 0 0 1
f 101 0 8192 19 .5 1 270 1  ; the slope of the grains
f 102 0 32 -2 1 1.25 1.5 1.75 2 2.5 3 3.5 4  ; ratios for the random harmonics
f 151 0 32 -2 .5 1 .625 .75 .875 1 1.125 1.25 1.375 1.5 1.625 1.75 1.875 2  ; playback rates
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
