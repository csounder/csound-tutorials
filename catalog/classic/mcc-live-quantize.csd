<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-live-quantize.csd: Notes Wait for the Beat
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 65537, 10, 1     ; A SINE WAVE

giSubDiv  =         1000                   ; SUBDIVISION OF THE BEAT (ESSENTIALLY THIS WILL DETERMINE THE PRECISION OF THE QUANTIZING EFFECT
gkTempoClock init      0                   ; INITIALISE VARIABLE FOR MAIN CLOCK

; maxalloc 4,1    ;POLYPHONY CONTROL FOR THE SOUND PREODUCING INSTRUMENT
          instr     1999                   ; the end
          event_i   "e", 0, 12
          endin

          instr     10                     ; GUI
gkLiveQuantize init      0                 ; On
kB_ON     trigger   gkLiveQuantize, 0.5, 0
          schedkwhen kB_ON, 0, 0, 2, 0, -1 ; Start instr

gkTempo   init      70                     ; Beat subdivision, 1 to 999
gkNoteVal init      1                      ; Beat, 1 to 4
gkMetroGain init      1                    ; Metronome volume, 0 to 1
          endin

          instr     1                      ; MIDI TRIGGERED INSTRUMENT
icps      =         cpsmidinn(p4)
iamp      =         0+p5*(0.2-(0))/127
idelay    =         frac(i(gkTempoClock))
idelay    =         (1-idelay)*(60/(i(gkTempo)*i(gkNoteVal)))
          event_i   "i", p1+3, idelay, 1, icps, iamp
          endin

          instr     2                      ; TURNS ON THE QUANTIZER
gkTempoClock init      0                   ; INITIALISE VARIABLE FOR MAIN CLOCK
          if gkLiveQuantize!=0 goto CONTINUE
          turnoff

CONTINUE:
kTrigger  metro     (gkTempo*giSubDiv*gkNoteVal)/60
          schedkwhen kTrigger, 0, 0, p1+1, 0, 0.001

kMetronome metro     gkTempo/240
kbeat     =         240/gkTempo
          schedkwhen kMetronome, 0, 0, 5, 0, .05, 600, 0
          schedkwhen kMetronome, 0, 0, 5, kbeat*.25, .05, 300, 1
          schedkwhen kMetronome, 0, 0, 5, kbeat*.50, .05, 300, 2
          schedkwhen kMetronome, 0, 0, 5, kbeat*.75, .05, 300, 3
          endin

          instr     3                      ; INCREMENT THE CLOCK BY 1 SUBDIVISION
kTempoClock =         gkTempoClock + (1/giSubDiv)
gkTempoClock =         kTempoClock
          turnoff
          endin

          instr     4                      ; SOUND PRODUCING INSTRUMENT
aenv      expseg    0.0001, 0.01, 1, p3-0.01, 0.0001
a1        oscili    aenv*p5, p4, gisine
          outs      a1*4.9, a1*4.9
          endin

          instr     5                      ; METRONOME SOUND GENERATOR
          if gkLiveQuantize=0 then
          turnoff
          endif

aenv      linseg    0, 0.001, 1, p3-0.001, 0
asig      oscili    0.2*aenv*i(gkMetroGain), p4, gisine
          outs      asig*4.9, asig*4.9

          schedkwhen 1, 0, 0, 6, 0, 0, p5  ; START (ONLY INIT) BAR DISPLAY INSTR
          endin

          instr     6                      ; BAR DISPLAY
; All leds OFF

; One led ON
          if p4 = 0 igoto BAR1
          if p4 = 1 igoto BAR2
          if p4 = 2 igoto BAR3
          if p4 = 3 igoto BAR4

BAR1:

          igoto END
BAR2:

          igoto END
BAR3:

          igoto END
BAR4:

          igoto END
END:
          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
i 10   0 14  ; GUI - REAL TIME PERFORMANCE FOR 1 HOUR
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
