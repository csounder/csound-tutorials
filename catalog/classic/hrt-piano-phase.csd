<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-piano-phase.csd: An Electric Piano for Phase Music
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1      ; gui
gkndxatt  init      0.002  ; Index 1: Attack, 0.001 to 8
gkndxdec  init      5      ; Index 1: Decay, 0 to 15
gkndxslev init      0      ; Index 1: Sustain, 0 to 1
gkndxrel  init      0.1    ; Index 1: Release, 0 to 15
gkndxatt2 init      0.002  ; Index 2: Attack, 0.001 to 8
gkndxdec2 init      5      ; Index 2: Decay, 0 to 15
gkndxslev2 init      0     ; Index 2: Sustain, 0 to 1
gkndxrel2 init      0.1    ; Index 2: Release, 0 to 15
gkampatt  init      0.002  ; Amplitude: Attack, 0.001 to 8
gkampdec  init      6      ; Amplitude: Decay, 0 to 15
gkampslev init      0      ; Amplitude: Sustain, 0 to 1
gkamprel  init      0.1    ; Amplitude: Release, 0 to 15
gkcutoff  init      6000   ; Filter: Cutoff, 100 to 8000
gkreson   init      1      ; Filter: Resonance, 1 to 100
gkpan     init      0.5    ; Pan, 0 to 1
gkchorus  init      0.333  ; Chorus, 0 to 1
gkvol     init      1      ; Volume, 0 to 1
gkmodratio init      1     ; Modulation: Ratio 1, 0.005 to 20
gkmodratio2 init      2    ; Modulation: Ratio 2, 0.005 to 20
gkindex   init      3      ; Modulation: Index 1, 0.005 to 20
gkindex2  init      2      ; Modulation: Index 2, 0.005 to 20
          endin

          instr     2      ; FM (PM)
icps      =         cpsmidinn(p4)
iamp      =         1*p5/127

i1div2pi  =         0.1592
ipanR     =         i(gkpan)
ipanL     =         1-ipanR

kvol      =         .61*gkvol
kpeakdev  =         iamp * gkindex * i1div2pi
kpeakdev2 =         iamp * gkindex2 * i1div2pi

; ENVELOPES
kndxenv   madsr     i(gkndxatt), i(gkndxdec), i(gkndxslev) + .0000001, i(gkndxrel)
kndxenv2  madsr     i(gkndxatt2), i(gkndxdec2), i(gkndxslev2) + .0000001, i(gkndxrel2)
kampenv   madsr     i(gkampatt), i(gkampdec), i(gkampslev) + .0000001, i(gkamprel)

; STEREO "CHORUS" ENRICHMENT USING JITTER
kjitL     jitter    i(gkchorus)*3, 2, 5.3
kjitR     jitter    i(gkchorus)*3, 1.5, 5

; MODULATORS
aModulator oscil     kpeakdev * kndxenv, icps * gkmodratio, 1
aModulator2 oscil     kpeakdev2 * kndxenv2, icps * gkmodratio2, 1
aCarrierL phasor    icps + kjitL
aCarrierR phasor    icps + kjitR
aCarrierL table     aCarrierL + aModulator + aModulator2, 1, 1, 0, 1
aCarrierR table     aCarrierR + aModulator + aModulator2, 1, 1, 0, 1
aSigL     =         aCarrierL * iamp * kampenv
aSigR     =         aCarrierR * iamp * kampenv

aFilterL  bqrez     aSigL, gkcutoff, gkreson
aFilterR  bqrez     aSigR, gkcutoff, gkreson
aFilterL  balance   aFilterL, aSigL
aFilterR  balance   aFilterR, aSigR
          outs      aFilterL * kvol * ipanL, aFilterR * kvol * ipanR
          endin

          instr     3      ; init

          endin
</CsInstruments>
<CsScore>
f 1 0 65537 10 1

i 1 0 14  ; gui
i 3 1 0  ; init
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
