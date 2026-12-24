<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-toggle-five.csd: Five Toggles for a Performance
; Pedro Sodre. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Pedro Sodre - MIDI Toggle Model1a

; turnon 1
          turnon    2
          instr     1999                                        ; the end
          event_i   "e", 0, 11
          endin

          instr     1
; if you play MIDI notes 60 or 62 an impulse will be generated in a corresponding a-rate variable.

inote     =         p4
; print inote

          if inote = 60 then
ares1     mpulse    1, kr
          elseif inote = 62 then
ares2     mpulse    1, kr
          elseif inote = 64 then
ares3     mpulse    1, kr
          elseif inote = 65 then
ares4     mpulse    1, kr
          elseif inote = 67 then
ares5     mpulse    1, kr
          endif

; the arate is converted into krate
gkres1    =         k(ares1)
gkres2    =         k(ares2)
gkres3    =         k(ares3)
gkres4    =         k(ares4)
gkres5    =         k(ares5)

          endin

          instr     2

; change this init value to 1 if the toggle should start in an "on" state
ktoggle1  init      0
; if there is an impulse in gkres, the toggle goes to 1. If another impulse happens, the toggle goes back to 0
          if gkres1 = 1 then
          event     "i", 3, 0, -1, .002, 220, 342, 489, 868, 1110, 1920, 20 ; Large tube
ktoggle1  =         ktoggle1 + 1
          elseif ktoggle1 = 2 then
ktoggle1  =         0
          event     "i", 3, 0, 0, 0.002, 220, 342, 489, 868, 1110, 1920, 20
          else
ktoggle1  =         ktoggle1
          endif

; second toggle. same logic
ktoggle2  init      0
          if gkres2 = 1 then
          event     "i", 3, 0, -1, .1, 2000, 2840, 4290, 5833, 8256, 13500, 20 ; Ceramic plate
ktoggle2  =         ktoggle2 + 1
          elseif ktoggle2 = 2 then
ktoggle2  =         0
          event     "i", 3, 0, 0, .1, 2000, 2840, 4290, 5833, 8256, 13500, 20
          else
ktoggle2  =         ktoggle2
          endif

; third toggle. same logic
ktoggle3  init      0
          if gkres3 = 1 then
          event     "i", 3, 0, -1, 0.1, 1600, 2468, 3866, 4384, 8500, 14056, 20 ; Another Plate
ktoggle3  =         ktoggle3 + 1
          elseif ktoggle3 = 2 then
ktoggle3  =         0
          event     "i", 3, 0, 0, 0.1, 1600, 2468, 3866, 4384, 8500, 14056, 20
          else
ktoggle3  =         ktoggle3
          endif

; fourth toggle. same logic
ktoggle4  init      0
          if gkres4 = 1 then
          event     "i", 3, 0, -1, .005, 08.00, 08.07, 09.00, 09.03, 09.07, 10.00, 10 ; C minor
ktoggle4  =         ktoggle4 + 1
          elseif ktoggle4 = 2 then
ktoggle4  =         0
          event     "i", 3, 0, 0, .005, 08.00, 08.07, 09.00, 09.03, 09.07, 10.00, 10
          else
ktoggle4  =         ktoggle4
          endif

; fifth toggle. same logic
ktoggle5  init      0
          if gkres5 = 1 then
          event     "i", 3, 0, -1, .005, 08.00, 08.07, 09.00, 09.04, 09.09, 10.00, 10 ; C major6
ktoggle5  =         ktoggle5 + 1
          elseif ktoggle5 = 2 then
ktoggle5  =         0
          event     "i", 3, 0, 0, .005, 08.00, 08.07, 09.00, 09.04, 09.09, 10.00, 10
          else
ktoggle5  =         ktoggle5
          endif

; global variables so it can be used in the code

; printing the toggle values at k-rate
; printk 0, gktoggle1, 0, 1
; printk 0, gktoggle2, 0, 1

; printing toggle1 and toggle2 values every second
; printks "toggle1 = %d, toggle2 = %d\\n", 1, gktoggle1, gktoggle2

          endin

          instr     3                                           ; 'Reson' filter bank - Based on the 'FilterBank' plug-in by
; Michael Norris for SoundEffects/SoundMaker.

ipitch1   =         (p5 < 20 ? cpspch(p5) : p5)                 ; Filter 1 freq
ipitch2   =         (p6 < 20 ? cpspch(p6) : p6)                 ; Filter 2 freq
ipitch3   =         (p7 < 20 ? cpspch(p7) : p7)                 ; Filter 3 freq
ipitch4   =         (p8 < 20 ? cpspch(p8) : p8)                 ; Filter 4 freq
ipitch5   =         (p9 < 20 ? cpspch(p9) : p9)                 ; Filter 5 freq
ipitch6   =         (p10 < 20 ? cpspch(p10): p10)               ; Filter 6 freq
iband     =         p11                                         ; Filter bandwidth

ainL      diskin2   "fox.wav", 1, 0, 1                          ; the live input
ainR      =         ainL

ilevel    =         p4

ares1     reson     ainL, ipitch1, iband
ares2     reson     ainL, ipitch2, iband
ares3     reson     ainL, ipitch3, iband
ares4     reson     ainL, ipitch4, iband
ares5     reson     ainL, ipitch5, iband
ares6     reson     ainL, ipitch6, iband

aout      =         (ares1 + ares2 + ares3 + ares4 + ares5 + ares6)/6

          outs      (aout*ilevel)*.56, (aout*ilevel)*.56

          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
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
</CsScore>
</CsoundSynthesizer>
