<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-intro.csd: The First Instrument
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; INTRO.O - A SIMPLE ORCHESTRA WITH ONE INSTRUMENT.  THIS INSTRUMENT
; CONSISTS OF ONE OSCILLATOR WITH AMPLITUDE DEFINED BY A LINEN STATEMENT

; p3           =         DURATION OF A NOTE
; p4           =         MAN AMPLITUDE FOR LINEN STATEMENT
; p5           =         FREQUENCY IN HZ
; p6           =         ATTACK TIME IN SECONDS
; p7           =         DECAY TIME IN SECONDS

          instr     1
k1        linen     p4, p6, p3, p7
a1        oscili    k1, p5, 1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; Intro.s - a simple score using instrument 1 from intro.o

; Waveform for the oscillator - a sine wave

f 1 0 1024 9 1 1 0

;   start dur amp  freq  attack decay
i 1 1     3.5 .305 263.6 .5     1.5
i 1 2     .   .    349.2 .      .
i 1 3     .   .    392.2 2.0    .1
i 1 4     .   .    523.2 .      .
e
</CsScore>
</CsoundSynthesizer>
