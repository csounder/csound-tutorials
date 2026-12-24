<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; comajuncosas-wts8.csd: Wave Terrain, Two Waves
; Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1                       ; SURFACE GENERATOR
p3        =         .1
gisize    =         256                     ; NUMBER AND SIZE OF THE TABLES
gifn0     =         301
krow      init      0

; FILL isize TABLES OF SIZE isize TO CREATE THE SURFACE

iafno     ftgen     3, 0, gisize+1, 19, .5, 1, 0, 1

loop:
irow      =         i(krow)
imult     tablei    irow, 3
iftnum    =         gifn0+i(krow)
iafno     ftgen     iftnum, 0, gisize+1, 11, 50, 1, imult

krow      =         krow + 1
          if krow >= gisize + 2 goto end
          reinit    loop

end:
          endin

          instr     2                       ; ORBIT & WAVEFORM GENERATOR

inote     =         p4
iamp      =         .61

; SET A SPIRAL OF kradius TO INDEX THE SURFACE

kradius   linen     .5, .5, p3, p3-1
kx        oscili    kradius, inote, 1       ; SINE
ky        oscili    kradius, inote, 2, 1/4  ; COSINE

; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES

kfndown   =         int(ky*gisize) + gifn0
kfnup     =         int(1+ky*gisize) + gifn0
kndx      =         kx                      ; NORMALIZED 0 TO 1

          igoto end

; table     read

azdown    tableikt  kndx, kfndown, 1, .5, 1
azup      tableikt  kndx, kfnup, 1, .5, 1

; LINEAR INTERPOLATION

ay        upsamp    frac(ky*gisize)

az        =         (1-ay)*azdown + ay*azup

; FINAL OUTPUT & ENDIN
          outall    iamp*az

end:
          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; a sine wave from -1 to 1 for table index
f 2 0 8193 19 1 1 0 1  ; a sine wave from 0 to 1 for table number

i 1 0 1
s
i 2 0 3 100
i 2 3 3 200
i 2 6 6 400
</CsScore>
</CsoundSynthesizer>
