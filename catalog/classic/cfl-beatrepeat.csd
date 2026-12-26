<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-beatrepeat.csd: Beat Repeat
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1

aInL      diskin2   "fox.wav", 1, 0, 1  ; the live input
aInR      =         aInL

kdur      init      0.25                ; Duration, 0.001 to 30
kpitch    init      1                   ; Pitch, 0.25 to 4
kloop     init      1                   ; Loop, 0 to 1
kdur      init      1

          if(kloop == 1) then
repeat:
abufferL, ktrig sndloop   aInL, kpitch, kloop, i(kdur), 0
abufferR, ktrig sndloop   aInR, kpitch, kloop, i(kdur), 0
          rireturn
abufscale =         1
ainscale  =         0

          endif
          if(kloop == 0) then
          reinit    repeat
abufscale =         0
ainscale  =         1
          endif
          outs      ((aInL*ainscale)+(abufferL*abufscale))*.85, ((aInR*ainscale)+(abufferR*abufscale))*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
