<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-toggle-count.csd: A Toggle in Two Lines
; John ffitch. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicntNote cntCreate 1  ; ignore note-off message to turn MIDI notes into toggles

          instr     1

inote     =         p4

          if (inote == 60) then
i2        count_i   gicntNote

          if i2==0 then
          event_i   "i", 2, 0, -1
          else
          event_i   "d", 2, 0, -1
          endif
          endif
          endin

          instr     2
asig      oscil     .5, 440
          outall    asig
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
