<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-simple-fm-synth.csd: Two-Operator FM Synth
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Make sure CsOptions are not ignored in the preferences,
; Otherwise Realtime MIDI input will not work.

          instr     1         ; Simple two operator FM synth

ifreq     =         cpsmidinn(p4) ; From cpsmidinn(p4) in the score or cps from MIDI note

kmodfactor init      3.14     ; Modulator: Frequency factor, 0 to 20
kmodindex init      1.885     ; Modulator: Index, 0 to 5
; Mod envelope
kmodatt   init      0.220001  ; Modulator: A, 1e-06 to 1
kmoddec   init      0.6       ; Modulator: D, 1e-06 to 1
kmodsus   init      0.62      ; Modulator: Modsus, 0 to 1
kmodrel   init      0.460001  ; Modulator: R, 1e-06 to 1
amodenv   madsr     i(kmodatt), i(kmoddec), i(kmodsus), i(kmodrel)

kmodfreq  =         kmodfactor*ifreq
; Index = Am * fc/fm
kmodamp   =         kmodindex*kmodfactor*ifreq
; Modulator 2
amod      poscil    amodenv*kmodamp, kmodfreq, 1

; Carrier amp envelope
kaatt     init      0.050001  ; Carrier amplitude envelope: Attack, 1e-06 to 1
kadec     init      0.110001  ; Carrier amplitude envelope: Decay, 1e-06 to 1
kasus     init      0.68      ; Carrier amplitude envelope: Asus, 0 to 1
karel     init      0.460001  ; Carrier amplitude envelope: Release, 1e-06 to 1
aenv      madsr     i(kaatt), i(kadec), i(kasus), i(karel)

; Carrier
aout      poscil    aenv, ifreq+amod, 1

; Output
klevel    init      0.212121  ; Carrier amplitude envelope: R, 0 to 1

          outs      aout*klevel, aout*klevel
          endin

          instr     98        ; Trigger instrument from button
kfreq     init      312.2     ; Frequency, 20 to 2000
          event     "i", 1, 0, p3, kfreq
          turnoff
          endin

          instr     99        ; Always on instrument
; This instrument updates the modulator's frequencies
; which depend on the base frequency and the freq.
; factors.
kfreq     init      312.2     ; Frequency, 20 to 2000
kmodfactor init      3.14     ; Modulator: Frequency factor, 0 to 20

; Display spectrum
aoutl, aoutr monitor

; Turn on or off according to checkbox

kon       init      0         ; On, 0 to 1
ktrig     changed   kon

          if ktrig == 1 then
          if kon == 1 then
          event     "i", 1, 0, -1, kfreq
          elseif kon == 0 then
          turnoff2  1, 0, 1
          endif
          endif

          endin

          instr     setup

          turnoff
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
i 99      0   14
i "setup" 0.5 0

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

i 98 0 3
</CsScore>
</CsoundSynthesizer>
