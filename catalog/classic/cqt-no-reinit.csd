<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-no-reinit.csd: Sliders without a Reinit
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; This table maps menu values to vco2 oscillator modes
giwavemodes ftgen     0, 0, 8, -2, 0, 10, 12

          instr     1       ; read widgets
; When values from sliders are to be used on the init pass,
; they must be read outside the instrument, because
; they are not read during the init pass
gkwave    init      1       ; Select waveform from this menu, 0 to 2: saw | square | triangle
gkfreq    init      703.03  ; Frequency, 200 to 800
          endin

          instr     10
kenv      adsr      p3/5, p3/5, 0.6, p3/2
imode     tab_i     i(gkwave), giwavemodes
aout      vco2      0.1, i(gkfreq), imode
          outs      (aout*kenv)*7.2, (aout*kenv)*7.2
          endin
</CsInstruments>
<CsScore>
i 1 0 36

i 10 0 5
</CsScore>
</CsoundSynthesizer>
