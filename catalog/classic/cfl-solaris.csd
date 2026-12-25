<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-solaris.csd: Solaris
; Trev Wignall. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

icps      =         cpsmidinn(p4)

km1       init      0.5   ; mass1
km2       init      0.35  ; mass2

ksep      init      2.2   ; starsep

ix        =         0     ; x
iy        =         0.1   ; y
iz        =         0     ; z

ivx       =         0.5   ; vx
ivy       =         0.6   ; vy
ivz       =         -0.1  ; vz

idelta    =         0.1   ; Speed, 0.01 to 1

id        =         idelta*icps/65
ifric     =         -0.1  ; friction

ax, ay, az planet    km1, km2, ksep, ix, iy, iz, ivx, ivy, ivz, id, ifric
kmgate    linsegr   0, .01, 1, .5, 0

axg       =         ax * 5000 * kmgate
ayg       =         ay * 5000 * kmgate
azg       =         az * 5000 * kmgate

axl       limit     axg, -10000, 10000
ayl       limit     ayg, -10000, 10000
azl       limit     azg, -10000, 10000
          outs      ((axl+azl)/65536)*.7, ((ayl-azl)/65536)*.7

          endin
</CsInstruments>
<CsScore>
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
