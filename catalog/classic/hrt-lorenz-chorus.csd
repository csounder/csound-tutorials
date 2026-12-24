<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-lorenz-chorus.csd: Lorenz Chorus
; Steven Cook. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1          ; Lorenz Attractor Chorus

ilevl     =         p4*.7      ; Output level
idelay    =         p5/1000    ; Delay in ms
idepth    =         p6/1000    ; Depth in ms
isv       =         p7         ; S
irv       =         p8         ; R
ibv       =         p9         ; V
ix        =         p10        ; X position
iy        =         p11        ; Y position
iz        =         p12        ; Z position
irate     =         p13/10000  ; Rate
imax      =         1

ainL      diskin2   "fox.wav", 1, 0, 1 ; the live input
ainR      =         ainL

ax, ay, az lorenz    isv, irv, ibv, irate, ix, iy, iz, 1

achor1    flanger   ainL, (ax/18)*idepth + idelay, 0, imax
achor2    flanger   ainL, (ay/18)*idepth + idelay, 0, imax
achor3    flanger   ainL, (az/18)*idepth + idelay, 0, imax
          outs1     ((achor1 + achor2*.707)*ilevl)*.71
          outs2     ((achor3 + achor2*.707)*ilevl)*.71

          endin
</CsInstruments>
<CsScore>
; Delay and Depth in ms

;   Strt Leng Levl Delay Depth S  R  V     X    Y    Z    Rate
i 1 0.00 36   1.00 20.0  2.50  10 28 2.667 0.60 0.60 0.60 0.50
e
</CsScore>
</CsoundSynthesizer>
