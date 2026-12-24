<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-06a01.csd: Play a File
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example written by Iain McCurdy

          instr     1       ; play audio from disk using diskin2 opcode
kSpeed    init      1       ; playback speed
iSkip     init      0       ; inskip into file (in seconds)
iLoop     init      0       ; looping switch (0=off 1=on)
; READ AUDIO FROM DISK
a1        diskin2   "loop.wav", kSpeed, iSkip, iLoop
          outall    a1*.89  ; send audio to outputs
          endin
</CsInstruments>
<CsScore>
i 1 0 6
e
</CsScore>
</CsoundSynthesizer>
