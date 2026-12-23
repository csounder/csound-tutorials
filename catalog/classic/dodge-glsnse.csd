<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; dodge-glsnse.csd: Gliding Noise
; Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; GLSNSE.O
; CSOUND CODE FOR RANDOM RING MODULATING INSTRUMENT DESCRIBED IN SECTION
; 3.11B AND FIGURE. 3.25 OF "COMPUTER MUSIC" - DODGE

          instr     1

; p3           =         dur
; p4           =         pitch
; p5           =         amp
; p6           =         bw%
; p7           =         gliss interval (in octave.point.decimal notation)

ifreq     =         cpspch(p4)  ; CONVERT PITCH TO HZ
iband     =         p6*ifreq    ; BANDWIDTH AS A PERCENTAGE OF STARTING FREQUENCY
ioct      =         octpch(p4)  ; CONVERT PITCH TO OCTAVE.POINT.DECIMAL NOTATION
igliss    =         p7          ; GLISS INTERVAL IN OCTAVE NOTATION

amp       randi     p5, iband
aenv      linen     amp, .01, p3, .05
agliss    linseg    0, p3, igliss
afreq     =         cpsoct     (ioct+agliss)

aout      oscili    aenv, afreq, 1
          outall    aout
          endin
</CsInstruments>
<CsScore>
; GLSNSE.S
; Score for the ring modulating instrument in section 3.11b and figure 3.25 of
; "COMPUTER MUSIC" - DODGE

f 0 11
f 1 0 1024 9 1 1 0

;        start   dur     pitch   amp     bw%     gliss_interval
i 1 1 4 8.00 .763 .01 .81
i 1 6 4 8.10 .763 .01 -.81
e
</CsScore>
</CsoundSynthesizer>
