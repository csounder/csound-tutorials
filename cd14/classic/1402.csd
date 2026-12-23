<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1402.csd: A Program That Writes a Scale
; David Rossiter. From The Csound Book, CD-ROM chapter 14. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; THE ORCHESTRA THAT THE PROGRAM WRITES
kenv      linseg    0, .01, .3, p3-.03, .3, .02, 0
asig      oscil     kenv, p4, 1
          outall    asig
          endin

          instr     100               ; THE LOOP OF THE PROGRAM
istart    =         0
idur      =         p6                ; note_duration
ipitch    =         p4                ; pitch_start
loop:
          event_i   "i", 1, istart, idur, ipitch
istart    =         istart+idur
ipitch    =         ipitch+1
          if        ipitch < p5 igoto loop
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; FROM 50 TO 150 Hz IN STEPS OF 1 Hz
; ins  strt  dur  start  end   notedur
i 100  0     0    50     150   .5

; FROM 200 TO 1200 Hz, MUCH FASTER
; ins  strt  dur  start  end   notedur
i 100  51    0    200    1200  .01

e 62 ; time for the last notes
</CsScore>
</CsoundSynthesizer>
