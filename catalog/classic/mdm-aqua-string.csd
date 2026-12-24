<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-aqua-string.csd: Aqua String
; Jason Wan. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; AQUA STRING

; granular synthesis with a dynamic wavetable (scanu) as the "source". Adjustable grain size, chorusing, vibrato amount, portamento, low-pass filter cutoff, keytracking amount, and reverb send amount. Scanned wavetable is a modified version of a scanned synthesis instrument created by Shengzheng Zhang.

; generate tables needed
itmp      ftgen     1, 0, 128, 7, 0, 64, 1, 64, 0
itmp      ftgen     2, 0, 128, -7, 1, 128, 1
itmp      ftgen     3, 0, 16384, -23, "string-128.matrix"
itmp      ftgen     4, 0, 128, -7, 0.5, 128, 0
itmp      ftgen     5, 0, 128, -7, 1, 128, 1
itmp      ftgen     6, 0, 128, -7, 0, 128, 0
itmp      ftgen     7, 0, 128, -7, .001, 128, 128
itmp      ftgen     8, 0, 4096, 10, 1
itmp      ftgen     9, 0, 512, 20, 2

; getting reverb ready
garevl    init      0
garevr    init      0

          instr     1

ain       init      0
kpan      randomi   0.2, 0.8, 0.2, 3                     ; random panning
kpitch    =         cpsmidinn(p4)
ipitch    =         cpsmidinn(p4)
kenvm     madsr     0.02, 0.6, 0.2, 1
kenvstf   madsr     0.8, 0.6, 0.8, 1
kvib      lfo       1, 5
ifnvel    =         1
ifnmass   =         2
ifnstif   =         3
ifncentr  =         4
ifndamp   =         5
kstif     =         0.3 + 0.1*kvib*kenvstf
kmass     =         10-(5*kenvm)                         ; mass decreases as note is held
kcentr    =         0.1
kdamp     =         -0.02
ileft     =         0.2
iright    =         0.8
kpos      =         0.2
kstrngth  =         0.005

; set up dynamic wavetable (scanned synthesis)
          scanu     1, 0.1, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, 0.2, -8

kamp      madsr     0.01, 20, 1, 2.5                     ; amp env
ivibamt   =         8                                    ; controller 23, 1 to 15
kvibr     linsegr   0, 2, ivibamt, 120, ivibamt, 2.2, 0  ; make vibrato fade in
avib      lfo       kvibr, 6                             ; vibrato
kpchoff   init      25                                   ; controller 22, 0.0 to 50.0
kgdur     init      0.055                                ; controller 21, 0.01 to 0.1
kvol      init      0.175                                ; controller 25, 0.0 to 0.35
kporta    init      0.25                                 ; controller 24, 0 to 0.5
kfreq     portk     ipitch, kporta                       ; portamento

; granular synthesis using the scanned waveform as the source
a1        grain     (1-kvol)*kamp, kfreq+avib, 1200, 0.4, kpchoff, kgdur, 8, 9, 0.3
a1        =         a1*0.01

klpf      init      550                                  ; controller 26, 100 to 1000
kcut      port      klpf, 0.02                           ; make cutoff modulation smoother
ikeytrk   =         (ipitch*-1)+(ipitch*4-((ipitch*-1)))*.5 ; controller 27, (ipitch*-1) to ipitch*4
ikey      =         ipitch+ikeytrk
ikey      limit     ikey, 0, 8000                        ; limit keytrack amount to avoid crazy blowups (something to do with sr?)

a1        dcblock   a1
asig      butterlp  a1, kcut+(ipitch+ikey)

ifin      =         1*p5/127                             ; velocity controls amp
asig      =         asig*ifin

asig      =         asig*kamp

al        =         asig*kpan
ar        =         asig*(1-kpan)

          outs      al*7.1, ar*7.1

irev      =         0.5                                  ; controller 28, 0 to 1
          vincr     garevl, al*irev
          vincr     garevr, ar*irev

          endin

          instr     2                                    ; reverb

adl, adr  reverbsc  garevl, garevr, 0.85, 18000
          outs      adl*7.1, adr*7.1
          clear     garevl
          clear     garevr

          endin
</CsInstruments>
<CsScore>
i 2 0 14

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
