<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2904.csd: Guitar Sub-Octave Generator
; Michael A. Pocino. From The Csound Book, chapter 29. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

        instr   2904        ; SUB-OCTAVE GENERATOR
idlev   =       p4          ; DIRECT GUITAR LEVEL
isublev =       p5          ; SUB-OCTAVE SIGNAL LEVEL
istl    =       0.4         ; SCHMITT TRIGGER LEVEL FOR SQUARE WAVE
iincr   =       sr/8        ; FOR INCREMENTING DIVIDE-BY-TWO-COUNTER
ain     soundin "guitar.aif" ; SOUND FILE TO BE PROCESSED
alpf    butterlp ain, 700   ; 700 HZ LPF
kpwr    rms     alpf
ahigh   table   (alpf-istl*kpwr)*6.5+16, 2
alow    table   (-alpf-istl*kpwr)*6.5+16, 2
asqr1   samphold ahigh-alow, ahigh+alow
adela   delay1  asqr1
agate   =       -asqr1+adela
aphs    phasor  abs(agate*iincr)
asub1   table   aphs, 1, 1
asub2   tone    asub1, 3000
asub    =       asub2*ain
aout    butterlp asub, 600
        outall  isublev*aout+idlev*ain
        endin
</CsInstruments>
<CsScore>
f1   0  2     2 -1 1            ; square wave
f2   0  32    7 0 16 0 0 1 16 1 ; comparator, 0 or 1

; THE GUITAR
; ins   strt  dur  direct  sub
i 2904  0     4    .8      0

; THE SUB-OCTAVE
; ins   strt  dur  direct  sub
i 2904  4.2   4    0       1

; BOTH
; ins   strt  dur  direct  sub
i 2904  8.4   4    .7      .5
</CsScore>
</CsoundSynthesizer>
