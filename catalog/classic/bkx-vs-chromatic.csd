<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-chromatic.csd: Virtual Sound: One Note Plays a Scale
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; chromscale.orc

          instr     1
iamp      =         ampdb(p4)
ipitch    =         p5               ; start pitch
ioctst    =         int(p5)          ; octave of start pitch
ioctend   =         int(p6)          ; octave of end pitch
isemist   =         frac(p5)*100     ; start pitch class
isemiend  =         frac(p6)*100     ; end pitch class
isemirng  =         (ioctend-ioctst)*12+(isemiend-isemist)+1
; total number of pitches to play
idur      =         p3/isemirng      ; duration for each partial event

from_there:
ifrq      =         cpspch(ipitch)   ; pitch to Hz conversion
kenv      linseg    0, .01, iamp, idur-.01, 0 ; envelope
          timout    0, idur, contin  ; re-init instrument every idur seconds
ipitch    =         ipitch+.01       ; and increment pitch for next event

          reinit    from_there
contin:
          rireturn
a1        oscili    kenv, ifrq, 1    ; sound synthesis
          outall    a1/12136
          endin
</CsInstruments>
<CsScore>
; chromscale.sco
f 1 0 4096 10 1 .3 .3 .2 0 .4
; p1 p2 p3 p4 p5 p6
; ins act dur dB start end
i 1   0   3   80 8     8.07
</CsScore>
</CsoundSynthesizer>
