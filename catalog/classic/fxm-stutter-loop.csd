<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-stutter-loop.csd: Stutter
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; load a mono sound (~ 6 seconds)
gi1       ftgen     1, 0, 0, -1, "sp_hamlet.aif", 0, 0, 0

          instr     1

; fixed loop duration (to generate rhythmic sequence)
iloopdur  init      .1

; start at 0 for 1 second, then 1 for 1 second, then 3 ...
; doesn't work
istart    init      0                                           ; <- comment
kstart    linseg    0, 1, 0, 0, 1, 1, 1, 0, 2, 1, 2, 0, 3, 1, 3 ; <-

; inversed
; start at 5 for 1 second, then 4 for 1 second, then 3 ...
; works
; istart init 5                                              ; <- uncomment
; kstart linseg 5, 1, 5, 0, 4, 1, 4, 0, 3, 1, 3, 0, 2, 1, 2  ; <

kend      =         kstart + iloopdur

asig      flooper2  1, 1, kstart, kend, .005, 1, istart, 0

          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
