<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-circularpan.csd: Circular Pan
; Steven Cook, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Circular Pan
; ; From The Csound Catalog - The Cook Collection,
; ;  Instruments and Effects by Steven Cook
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gkrate    init      0.5                 ; Rate, 0 to 3
gklr1     init      1                   ; Width, 0 to 1
gkfb1     init      0.87                ; Depth, 0 to 1
gkdir1    init      0                   ; Direction, 0 to 1
          seed      0

          turnon    10
          instr     1999                ; the end
          event_i   "e", 0, 30
          endin

          instr     10

kevent    init      1
          if (kevent == 1) then
kevent    =         7
          event     "i", 1, 0, 31536000
          endif
          endin

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

ain       =         aL+aR

ilevl     =         1
krate     tonek     gkrate, 20
klr1      tonek     gklr1, 20

klr       =         klr1/2

kfb1      tonek     gkfb1, 20
kfb       =         kfb1/2
ipos      =         0/360

kdir1     tonek     gkdir1, 20
kdir      =         kdir1/2

kSwitch   changed   kdir1
          if kSwitch=1 then
          reinit    START
          endif

START:
klfo1     oscili    klr, krate, 1, ipos + i(kdir)
klfo1     =         klfo1 + .5
klfo2     oscili    kfb, krate, 1, ipos + .75
klfo2     =         1 - (klfo2 + kfb)
ain       =         ain*klfo2
al        =         ain*sqrt(klfo1)
ar        =         ain*sqrt(1 - klfo1)
          rireturn

          outs      (al*ilevl)*.52, (ar*ilevl)*.52

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
f 1 0 8193 10 1  ; Sine
</CsScore>
</CsoundSynthesizer>
