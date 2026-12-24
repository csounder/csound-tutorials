<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-samplescan.csd: Random Crossfade through Eight Sounds
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; 8-way Interpolating Scanner (random crossfader)

ilevl     =         p4  ; Output level
irate     =         p5  ; Random rate

kdclick   linseg    0, .002, 1, p3-.004, 1, .002, 0
iseed     =         rnd(1)
krnd      randi     .5, irate, iseed
krnd      =         sqrt(krnd + .5)
krnd1     table     krnd, 1, 1, 0, 1
krnd2     table     krnd, 1, 1, .125, 1
krnd3     table     krnd, 1, 1, .250, 1
krnd4     table     krnd, 1, 1, .375, 1
krnd5     table     krnd, 1, 1, .500, 1
krnd6     table     krnd, 1, 1, .625, 1
krnd7     table     krnd, 1, 1, .750, 1
krnd8     table     krnd, 1, 1, .875, 1
ain1      diskin    "dl_break1.aif", 1, 0, 1
ain2      diskin    "hamlet.aif", 1, 0, 1
ain3      diskin    "guitar.aif", 1, 0, 1
ain4      diskin    "perotin.aif", 1, 0, 1
ain5      diskin    "marimba.aif", 1, 0, 1
ain6      diskin    "stoneflute.aif", 1, 0, 1
ain7      diskin    "dl_break3.aif", 1, 0, 1
ain8      diskin    "brahms.aif", 1, 0, 1
ain1      =         ain1*krnd1
ain2      =         ain2*krnd2
ain3      =         ain3*krnd3
ain4      =         ain4*krnd4
ain5      =         ain5*krnd5
ain6      =         ain6*krnd6
ain7      =         ain7*krnd7
ain8      =         ain8*krnd8
aout      sum       ain1, ain2, ain3, ain4, ain5, ain6, ain7, ain8
          outall    aout*kdclick*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 -7 1 512 0 3072 0 512 1  ; 1/4 Linear crossfade

;   Strt Leng Levl Rate
i 1 0.00 4.00 1.00 8.00
e
</CsScore>
</CsoundSynthesizer>
