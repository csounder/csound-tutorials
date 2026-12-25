<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-organ3.csd: Live Code Synth: Organ3, Claribel Flute
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

giorgan_claribel_flute =         ftgen(0, 0, 65536, 10, 1, ampdbfs(-30), ampdbfs(-35), ampdbfs(-40), ampdbfs(-32), ampdbfs(-40), ampdbfs(-42))

; Wavetable Organ using Flute 8' and Flute 4', wavetable based on Claribel Flute http://www.pykett.org.uk/the_tonal_structure_of_organ_flutes.htm
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.25
kfoot     init      0    ; Sixteen-foot stop, 0 to 1
kpan      init      0.5  ; Pan, 0 to 1
ksend     init      0.2  ; Reverb, 0 to 1

asig      =         oscili(iamp, icps, giorgan_claribel_flute)
asig      +=        oscili(iamp * kfoot, icps * 0.5, giorgan_claribel_flute)
asig      +=        oscili(iamp, icps * 2, giorgan_claribel_flute)

asig      *=        linen:a(1, .02, p3, .01)

aL, aR    pan2      asig, kpan
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99   ; the reverb of the library's mixer
ksize     init      0.7  ; Reverb size, 0.3 to 0.97
aL, aR    reverbsc  garvL, garvR, ksize, 12000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 3.8  48 90
i 1  0 1.9  60 75
i 1  0 1.9  64 85
i 1  0 3.8  67 80
i 1  2 1.9  62 100
i 1  2 1.9  65 90
i 1  4 3.8  43 75
i 1  4 1.9  59 85
i 1  4 1.9  62 80
i 1  4 3.8  67 100
i 1  6 1.9  60 90
i 1  6 1.9  64 75
i 1  8 4    48 85
i 1  8 4    60 80
i 1  8 4    64 100
i 1  8 4    72 90
i 99 0 14.5
e
</CsScore>
</CsoundSynthesizer>
