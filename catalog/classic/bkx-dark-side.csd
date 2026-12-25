<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-dark-side.csd: The Noise from On It's Dark Side
; John ffitch. From The Csound Catalog: Books, Concerts and Workshops. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gaa       init      0.

; ;; Basic gendy sound with cubic interpolation to remove buzz

          instr     1, 2, 3, 4
kpos      init      p6
; ; position takes a random walk
krate     init      0.5
kpos      +=        birnd(krate)
          if (kpos<0) then
          kpos+=360
          endif
          if kpos>360 then
kpos      -=        360
          endif
; ;kenv   linseg  0, 0.2, 1, p3, 1
; ;printk2 kpos
; ; move from chaos to something like coherence and back
kk        linseg    0.1, 2*p3/5, 1, p3/5, 1, 2*p3/5, 0.1
; ; limits to frq
ilower    =         cpspch(p4)
iupper    =         cpspch(p5)
aout      gendyc    0.05, 1, 1, 1, 1, ilower/kk, iupper*kk, 0.8, 0.4
; ; and output via HRTF
al, ar    hrtfmove2 aout, kpos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
          endin

          instr     5
kpos      init      0
kamp      init      0.2
kamp      +=        birnd(0.0005)  ; birnd(0.001)
kpos      +=        birnd(0.2)
kk        linseg    1, 3*p3/5, 1, 2*p3/5, 0.1
ilower    =         cpspch(p4)
iupper    =         cpspch(p5)
aout      gendyc    kamp, 1, 1, 1, 1, ilower/kk, iupper*kk, 0.8, 0.4
al, ar    hrtfmove2 aout/45, kpos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
          endin

          instr     6
kpos      init      p6
; ; position takes a random walk
krate     line      0.3, p3, 1
kpos      +=        birnd(krate)
          if (kpos<0) then
          kpos+=360
          endif
          if kpos>360 then
kpos      -=        360
          endif
; ;printk2 kpos
; ; move from  coherence to chaos
kk        line      1, p3, p8
; ; limits to frq
ilower    =         cpspch(p4)
iupper    =         cpspch(p5)
aout      gendyc    0.05, 1, 1, 1, 1, ilower/kk, iupper*kk, 0.5, 0.4
; ; and output via HRTF or ambisonics
aout      =         aout*p7
al, ar    hrtfmove2 aout, kpos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
gaa       +=        aout           ; May use later
          endin

          instr     7
aenv      line      0, p3, 2
asig      oscil3    aenv, cpspch(6.0)
al, ar    hrtfmove2 asig, 45, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
          endin

          instr     8
kpos      init      p6
; ; position takes a random walk
krate     line      0.3, p3*6, 1
kpos      +=        birnd(krate)
          if (kpos<0) then
          kpos+=360
          endif
          if kpos>360 then
kpos      -=        360
          endif
; ;printk2 kpos
; ; move from  coherence to chaos
kk        line      1, 6*p3, p8
; ; limits to frq
ilower    =         cpspch(p4)
iupper    =         cpspch(p5)
aout      gendyc    0.05, 1, 1, 1, 1, ilower/kk, iupper*kk, 0.5, 0.4
; ; and output via HRTF or ambisonics
aout      =         aout*p7
al, ar    hrtfmove2 aout, kpos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
gaa       +=        aout           ; May use later
          endin

          instr     10

kmin      init      100
kmax      init      0

kpos      init      0
krate     init      0.1
kpos      +=        birnd(krate)
kenv      linseg    0, 1, 1, p3-4, 1, 3, 0
kk        gendy     100, 1, 1, 1, 1, cpspch(9), cpspch(9), 0.5, 0.5
kk        =         abs(kk*100)

          if kmin > kk then
kmin      =         kk
; ;printk2 kmin
          endif
          if kmax < kk then
kmax      =         kk
; ;printk2 kmax
          endif
; ;printk2 kk

iatt      =         0.2+birnd(0.005)
idatt     =         0.5+birnd(0.05)
ijet      =         0.31+birnd(0.02)
a1        wgflute   0.3, kk+50, ijet, iatt, idatt, 0.2, 6, 0.04, -1
al, ar    hrtfmove2 kenv*a1, kpos, 0, "hrtf-44100-left.dat", "hrtf-44100-right.dat", 4, 9, 44100
          outs      al*.41, ar*.41
          endin

; ;; Reverb?

          instr     100
gaa       =         0
          endin

          instr     101
          exitnow
          endin
</CsInstruments>
<CsScore>
; an excerpt: the sections follow each other more quickly than in the piece
i 7  0  7
i 1  7  30 8.00 8.00 0
i 2  7  30 7.03 7.04 90
i 3  7  30 7.07 7.07 180
i 4  7  30 7.00 7.00 270
i 10 30 12
i 5  34 20 6    7
i 6  44 22 8.07 8.07 0   1   0.005
i 6  44 22 8.02 8.02 90  1   0.005
i 6  44 22 7.10 7.11 180 1   0.005
i 6  44 22 7.07 7.00 270 1   0.005
i 8  62 8  8.07 8.07 0   1.0 0.1
i 8  65 8  8.02 8.02 120 1.0 0.1
i 8  67 8  7.10 7.11 230 1.0 0.1
i 8  69 9  7.07 7.00 348 1.0 0.1
i 6  74 16 8.07 8.07 0   0.3 0.1
i 6  75 15 8.02 8.02 0   0.3 0.1
i 6  76 14 7.10 7.11 0   0.3 0.1
i 6  77 13 7.07 7.00 0   0.3 0.1
</CsScore>
</CsoundSynthesizer>
