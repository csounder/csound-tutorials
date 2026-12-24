<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-opcode-f.csd: Transpose, Then Stretch
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by Luis Salgueiro and joachim heintz

          opcode    Transpose, a, fk  ; transpose a monophonic input signal through FFT.
fsig, kInterval xin
fScaled   pvscale   fsig, semitone(kInterval)
aTransposed pvsynth   fScaled
          xout      aTransposed
          endop

          opcode    Stretch, f, ik
iTab, kSpeed xin
fStretch  pvstanal  kSpeed, 1, 1, iTab
          xout      fStretch
          endop

giFox     ftgen     0, 0, 0, 1, "fox.wav", 0, 0, 0

          instr     1
aSnd      diskin2   "fox.wav"
fSnd      pvsanal   aSnd, 1024, 256, 1024, 1
aTransposed Transpose fSnd, p4        ; p4 = transposition in semitones
          outall    aTransposed/2
          endin

          instr     2
fStretch  Stretch   giFox, transeg:k(1, p3, -3, 0)
aStretch  pvsynth   fStretch
          outall    aStretch
          endin
</CsInstruments>
<CsScore>
i 1 0 3 0
i 1 . . 7
i 1 . . 12
i 2 4 8
e
</CsScore>
</CsoundSynthesizer>
