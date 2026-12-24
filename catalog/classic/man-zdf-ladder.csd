<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-zdf-ladder.csd: Ladder without Delay
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asig      =         random:a(-1.0, 1.0)
asig      =         zdf_ladder(asig, expon(220, p3, 5000), p4)
          outs      asig*.47, asig*.47
          endin

          instr     2
asig      =         vco2(0.5, 220)
asig      =         zdf_ladder(asig, expon(220, p3, 5000), p4)
          outs      asig*.47, asig*.47
          endin

          instr     3
asig      =         vco2(0.5, p4)
asig      =         zdf_ladder(asig, expon(5000, p3, 200), 0.5 + p5* 24)
asig      *=        madsr(0.05, 0, 1, 0.25)
          outs      asig*.47, asig*.47
          endin

          instr     play_instr3
          schedule(3, 0, 0.25, mtof(48 + (p4 % 2) * 12), p4 / 16)

          if(p4 < 16) then
          schedule("play_instr3", 0.25, 0.25, p4 + 1)
          else
          event_i("e", 0.5,0)
          endif
          turnoff
          endin
</CsInstruments>
<CsScore>
i 1 0  2 0.5
i 1 +  . 1
i 1 +  . 4
i 1 +  . 10
i 1 +  . 18
i 1 +  . 24.5
i 2 12 2 0.5
i 2 +  . 1
i 2 +  . 4
i 2 +  . 10
i 2 +  . 18
i 2 +  . 24.5

s
i "play_instr3" 0 0.25 0
</CsScore>
</CsoundSynthesizer>
