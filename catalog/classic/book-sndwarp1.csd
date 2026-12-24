<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; book-sndwarp1.csd: Stretch Without a New Pitch
; Richard Karpen. From The Csound Catalog: Csound Book Authors. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     01
iamp      =         p4                ; AMPLITUDE SCALING OF SAMP
iatim     =         p5                ; STARTING TIME FACTOR
ibtim     =         p6                ; ENDING TIME FACTOR
iapch     =         p7                ; STARTING PITCH FACTOR
ibpch     =         p8                ; ENDING PITCH FACTOR
iwsize    =         p9                ; WINDOW SIZE IN SAMPS
irandw    =         p10               ; RAND WINDOW SIZE BW (IN SAMPS)
ioverlap  =         p11               ; DENS OF OVERLAPPING WINDOWS
ifn1      =         71                ; FTABLE SOUND
ifn2      =         81                ; FTABLE WINDOW
ibeg      =         0                 ; WHERE TO START READING FTABLE
itimemode =         0                 ; MAKE atimewarp SCALING FACTOR
atimewarp line      iatim, p3, ibtim  ; TIME SCALING
aresample line      iapch, p3, ibpch  ; PITCH SCALING
a1        sndwarp   iamp, atimewarp, aresample, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itimemode
          outall    a1
          endin
</CsInstruments>
<CsScore>
f 71 0 65536 -1 "speech1.aiff" 0 4 0  ; soundfile
f 81 0 512 20 1  ; Hamming Window
; p4 AMPLITUDE SCALING OF SAMP
; p5 STARTING TIME FACTOR
; p6 ENDING TIME FACTOR
; p7 STARTING PITCH FACTOR
; p8 ENDING PITCH FACTOR
; p9 WINDOW SIZE IN SAMPS
; p10    RAND WINDOW SIZE BW (IN SAMPS)
; p11    DENS OF OVERLAPPING WINDOWS

i 1 0 4 1 1 1 1 1 2000 200 10
</CsScore>
</CsoundSynthesizer>
