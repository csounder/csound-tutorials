<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-lpc-shape.csd: Only the Shape of the Spectrum
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel 2021

gifw      ftgen     0, 0, 1024, 20, 2, 1        ; Hanning window

          instr     1

iswap     =         p4                          ; decide which sample goes to pvslpc
          if iswap == 1 then
a1        diskin    "MSjungleMid.wav", 1, 0, 1  ; first the jungle
a2        diskin    "fox.wav", 1, 0, 1
          else
a1        diskin    "fox.wav", 1, 0, 1          ; then the fox
a2        diskin    "MSjungleMid.wav", 1, 0, 1
          endif
iorder    =         p5
fenv      pvslpc    a1, 1024, 128, p5, gifw
fsig      pvscale   fenv, 1.5                   ; convert lpc to pvs, for
a3        pvsynth   fsig                        ; scaling basic frequency 1.5 times
a3        dcblock   a3
          outs      a3*.1, a3*.1
          endin
</CsInstruments>
<CsScore>
;          jungle   order
i 1 0  10 1 10
i 1 11 10 1 150
s
i 1 2  10 0 10
i 1 13 10 0 150
e
</CsScore>
</CsoundSynthesizer>
