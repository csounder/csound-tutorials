<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; laz-tonewheel-organ.csd: Tonewheel Organ
; Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Classic style.
; From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giwheels  init      96
gawheels[] init      giwheels
          opcode    ToneWheel, 0, io
ibnd, icnt xin
          if icnt < ibnd-1 then
          ToneWheel ibnd, icnt+1
          endif
gawheels[icnt] oscili    1, cpspch(5+icnt/100)
          endop

gkpart[]  fillarray 0, 19, 12, 24, 31, 36, 40, 43, 48
gabus[]   init      9
          opcode    Note, 0, i
inote     xin
kcnt      init      0
knote     init      0
kcnt      =         0
          while kcnt < 9 do
knote     =         inote+gkpart[kcnt]
          if knote < giwheels && knote >= 0 then
gabus[kcnt] =         gabus[kcnt] + gawheels[knote]
          endif
kcnt      +=        1
          od
          endop

          opcode    Mixer, a, k[]
kbar[]    xin
asig      =         0
kcnt      =         0
kscl      =         0
          while kcnt < 9 do
asig      +=        gabus[kcnt]*kbar[kcnt]
gabus[kcnt] =         0
kscl      +=        kbar[kcnt]
kcnt      +=        1
          od
          xout      asig*0dbfs/(21+kscl*active:k(1))
          endop

ifn       ftgen     2, 0, 16384, 20, 3, 1
          opcode    VChorus, a, akp
asig, ks, ichorus xin
kdep[]    fillarray 0, 0.45, 0.66, 1
kset      =         (ks < 0 ? 0 : (ks > 3 ? 3 : ks))
adel      oscili    1.1*kdep[kset], 6.87, 2
amix      vdelay    asig, adel, 2
          xout      amix + asig*ichorus
          endop

          instr     1
          Note      p4-24
          endin

          instr     100
          ToneWheel giwheels
kbar[]    init      9
kdraw0    init      0.8  ; Drawbar 16', 0 to 1
kbar[0]   =         kdraw0
kdraw1    init      0.6  ; Drawbar 5 1 3', 0 to 1
kbar[1]   =         kdraw1
kdraw2    init      1    ; Drawbar 8', 0 to 1
kbar[2]   =         kdraw2
kdraw3    init      0.7  ; Drawbar 4', 0 to 1
kbar[3]   =         kdraw3
kdraw4    init      0.3  ; Drawbar 2 2 3', 0 to 1
kbar[4]   =         kdraw4
kdraw5    init      0.4  ; Drawbar 2', 0 to 1
kbar[5]   =         kdraw5
kdraw6    init      0.2  ; Drawbar 1 3 5', 0 to 1
kbar[6]   =         kdraw6
kdraw7    init      0.1  ; Drawbar 1 1 3', 0 to 1
kbar[7]   =         kdraw7
kdraw8    init      0.3  ; Drawbar 1', 0 to 1
kbar[8]   =         kdraw8
kvib      init      2    ; Vibrato, 0 to 3
asig      Mixer     kbar
aout      VChorus   asig, kvib, 1
          outall    clip(aout, 0, 0dbfs)
          endin
</CsInstruments>
<CsScore>
i 100 0  18
i 1   0  1.9 48 90
i 1   0  1.9 60 90
i 1   0  1.9 64 90
i 1   0  1.9 67 90
i 1   2  1.9 53 90
i 1   2  1.9 60 90
i 1   2  1.9 65 90
i 1   2  1.9 69 90
i 1   4  1.9 55 90
i 1   4  1.9 62 90
i 1   4  1.9 65 90
i 1   4  1.9 71 90
i 1   6  1.9 48 90
i 1   6  1.9 60 90
i 1   6  1.9 64 90
i 1   6  1.9 72 90
i 1   8  1.9 57 90
i 1   8  1.9 60 90
i 1   8  1.9 64 90
i 1   8  1.9 69 90
i 1   10 1.9 50 90
i 1   10 1.9 62 90
i 1   10 1.9 65 90
i 1   10 1.9 69 90
i 1   12 1.9 55 90
i 1   12 1.9 59 90
i 1   12 1.9 65 90
i 1   12 1.9 67 90
i 1   14 3.5 48 90
i 1   14 3.5 60 90
i 1   14 3.5 64 90
i 1   14 3.5 67 90
e
</CsScore>
</CsoundSynthesizer>
