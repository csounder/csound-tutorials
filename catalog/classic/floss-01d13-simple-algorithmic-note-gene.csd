<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-01d13-simple-algorithmic-note-gene.csd: Three Players, Weighted Dice
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giNotes   ftgen     0, 0, -100, -17, 0, 48, 15, 53, 30, 55, 40, 60, 50, 63, 60, 65, 79, 67, 85, 70, 90, 72, 96, 75
giDurs    ftgen     0, 0, -100, -17, 0, 2, 30, 0.5, 75, 1, 90, 1.5

          instr     1
kDur      init      0.5                               ; initial rhythmic duration
kTrig     metro     2/kDur                            ; metronome freq. 2 times inverse of duration
kNdx      trandom   kTrig, 0, 1                       ; create a random index upon each metro 'click'
kDur      table     kNdx, giDurs, 1                   ; read a note duration value
          schedkwhen kTrig, 0, 0, 2, 0, 1             ; trigger a note!
          endin

          instr     2
iNote     table     rnd(1), giNotes, 1                ; read a random value from the function table
aEnv      linsegr   0, 0.005, 1, p3-0.105, 1, 0.1, 0  ; amplitude envelope
iPlk      random    0.1, 0.3                          ; point at which to pluck the string
iDtn      random    -0.05, 0.05                       ; random detune
aSig      wgpluck2  0.98, 0.2, cpsmidinn(iNote+iDtn), iPlk, 0.06
          outall    aSig * aEnv
          endin
</CsInstruments>
<CsScore>
i 1 0    40  ; start 3 long notes close after one another
i 1 0.01 40
i 1 0.02 40
e
</CsScore>
</CsoundSynthesizer>
