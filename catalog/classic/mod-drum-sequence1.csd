<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-drum-sequence1.csd: A First Drum Sequencer
; Sam Marston. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          alwayson  "clock"
          alwayson  "sequencer"
          instr     1999                  ; the end
          event_i   "e", 0, 45
          endin

          instr     clock

gkTempo   =         100
gkSubdiv  =         4
gkTicks   =         (gkTempo/60)*gkSubdiv
gkMetro   metro     gkTicks
; printk2   gkMetro

; giCnt    cntCreate  16, 1
; gi     count

reset:
gkCount   init      1
          if (gkMetro == 1) then
gkCount   +=        1
          endif
          if (gkCount == gkSubdiv*4+1) then
          reinit    reset
          endif
          rireturn

; counter going up till isubdiv
; RESET:
; gkcount init 0
; if (kmetro == 1) then
; gkcount += 1
; endif
; if (gkcount == isubdiv*50) then
; reinit RESET
; endif
; rireturn

isubdiv   =         16
gibpm     =         100
gidur     =         ((60/gibpm)/isubdiv)  ; duration of each note at chosen subdiv
kmetro    metro     (gibpm/60)*isubdiv    ; Metro clocking at chosen subdivision (16th notes)

          endin

          instr     sequencer

          if gkCount == 1 then
gkTrig    =         1
          else
gkTrig    =         0
          endif

          schedkwhen gkTrig, 0, 1, "low", 0, 0.1

          schedkwhen gkMetro, 0, 0, "tick", 0, 0.1

          endin

          instr     tick

iamp      =         0.5
aEnv      expsegr   0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001
aTick     oscili    aEnv*iamp, 500

          outs      aTick, aTick

          endin

          instr     low

iamp      =         0.5
aEnv      expsegr   0.001, 0.01, 1, 0.3, 0.001, 0.1, 0.001
aTick     oscili    aEnv*iamp, 250

          outs      aTick, aTick

          endin
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
