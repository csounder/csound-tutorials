<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-log-fire.csd: Log Fire
; Rory Walsh. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
; sr is set by the host

; Rory Walsh 2017, based something Eric
; Grehan showed me in class. I basically
; swapped his use of the noise opcode
; for the dust2 opcode, which I think
; gives a better crackle.
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     CONTROLLER
kPlayButton init      1   ; playButton
          if changed(kPlayButton) == 1 then
          if kPlayButton == 1 then
          event     "i", "CRACKLE", 0, -1
          event     "i", "HISS", 0, 3600
          event     "i", "HISS", 0, 3600
          event     "i", "FLAMES", 0, 3600
          event     "i", "FLAMES", 0, 3600
          else
          turnoff2  "CRACKLE", 1, 0
          turnoff2  "HISS", 0, 0
          turnoff2  "FLAMES", 0, 0
          endif
          endif

          if kPlayButton==1 then
          if gausstrig:k(1,100,10)==1 then
          reinit    FLASH
          endif
FLASH:
kFlash    expon     exprand(0.3), 1, 0.1
          rireturn
; if changed:k(kR,kG,kB)==1 then
          if metro(16)==1 then

          endif
          endif
          endin

          instr     CRACKLE
a1        gausstrig 1, 16, 30
kCF       randomh   8.5, 14, 16
a1        reson     a1, cpsoct(kCF), cpsoct(kCF), 1
a1        *=        randomh:k(0.2, 1, 16)
aL, aR    pan2      a1, randomh:k(0.1, 0.9, 16)
          outs      (aL*0.5)*2.2, (aR*0.5)*2.2
          endin

          instr     HISS
kdB       randomh   -6, 0, 10
aNoise1   dust2     .05*port(ampdbfs(kdB), 0.1), randomi:k(4000, 8000, 0.6)
aFlt      butterhp  aNoise1, 4000
aFlt      tone      aFlt, 8000
aL, aR    pan2      aFlt, jspline(0.4, 1, 1)+0.5
          outs      (aL*0.04)*2.2, (aR*0.04)*2.2
          endin

          instr     FLAMES
a1        noise     7, 0
a2        butlp     a1, 40+a(jitter:k(25, 1, 50))
aL, aR    pan2      a2, jspline(0.4, 1, 3)+0.5
          outs      (aL*.2)*2.2, (aR*.2)*2.2
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
; starts instrument 1 and runs it for a week
i "CONTROLLER" 0 36
</CsScore>
</CsoundSynthesizer>
