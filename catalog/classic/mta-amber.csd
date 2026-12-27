<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-amber.csd: Amber: Tremolo and Pan with a Filter
; Jonathan Walter. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkFrequency init      0.4               ; Frequency, 0 to 1
gkAMDepth init      0.5                 ; AM depth, 0 to 1
gkLFO1toAM init      0.5                ; LFO: Depth, 0 to 1
gkSharpness init      1                 ; Sharpness, 0.05 to 1
gkDryWet  init      0.5                 ; Dry wet, 0.4 to 0.95
gkRange   init      0.5                 ; Range, 0 to 1
gkSync    init      0                   ; Sync
gkModFrequency init      0.5            ; Modulator: Frequency, 0 to 1
gkSubdivision init      5               ; Subdivision, 0 to 12
gkPanAmount init      0.5               ; Pan amount, 0 to 1
gkPan     init      0.5                 ; Pan, 0 to 1
gkLowerLimit init      240              ; Lower limit, 100 to 800
gkUpperLimit init      3000             ; Upper limit, 800 to 10000
gkFilterAmount init      0              ; Filter: Amount, 0 to 1
gkResonance init      0.8               ; Filter: Resonance, 0.4 to 0.95
gkViewToggle init      0                ; Filter: On
gkModShape init      0.5                ; Modulator: Modulation shape, 0 to 1
gkLFO1Shape init      1                 ; LFO: Shape, 1 to 5: Sine | Triangle | Square | Saw Up | Saw Down
; gamod = 0

          instr     1
ainL      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_1   =         ainL
ainR      diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_2   =         ainR
; variables
kamp1     =         1
kporttime =         0.005
; kcps1 chnget "LFOFreq"
; kcps2 chnget "ARangeFreq"
kcps      =         gkFrequency
kcps      portk     kcps, kporttime
kdw       =         gkAMDepth
kdw       portk     kdw, kporttime
klfoam    =         gkLFO1toAM
kbpm      chnget    "HOST_BPM"          ; get BPM from DAW
kbps      divz      60, kbpm, 1         ; safely divide BPM to BPS (per second)
kplay     chnget    "IS_PLAYING"        ; get playback info from DAW
ksharp    =         gkSharpness
ksharp    portk     ksharp, kporttime
kmix      =         gkDryWet
kmix      portk     kmix, kporttime
ktog      =         gkRange
ktrg      changed   ktog
ktog2     =         gkSync
ktrg2     changed   ktog2
; krndamt chnget "Random"
kmod      =         gkModFrequency
ksubdiv   =         gkSubdivision
kpan      =         gkPanAmount
kpan      portk     kpan, kporttime
kptog     =         gkPan
klow      =         gkLowerLimit
kup       =         gkUpperLimit
kflt      =         gkFilterAmount
kres      =         gkResonance
kbang     changed   kptog
kbang2    changed   ksubdiv
kview     =         gkViewToggle
kbang3    changed   kview

          if kview == 0 then            ; Mod view

          else                          ; Filter view

          endif

kfreq     =         kbps
; FIGURE OUT MATH OF DOTTED NOTES - currently its the same as the triplets, which means I'm close but no cigar.
          if ksubdiv == 0 then          ; whole note
kfreq     =         kfreq
          endif
          if ksubdiv == 1 then          ; half note dotted
kfreq     =         (kfreq * 2) - (1/2) * kfreq
          endif
          if ksubdiv == 2 then          ; half note
kfreq     =         kfreq * 2
          endif
          if ksubdiv == 3 then          ; quarter note triplet
kfreq     =         (kfreq * 2) + .5*(kfreq * 2)
          endif
          if ksubdiv == 4 then          ; quarter note
kfreq     =         kfreq * 4
          endif
          if ksubdiv == 5 then          ; eighth note triplet
kfreq     =         (kfreq * 4) + .5*(kfreq * 4)
          endif
          if ksubdiv == 6 then          ; eighth note
kfreq     =         kfreq * 8
          endif
          if ksubdiv == 7 then          ; sixteenth note triplet
kfreq     =         (kfreq * 8) + .5*(kfreq * 8)
          endif
          if ksubdiv == 8 then          ; sixteenth note
kfreq     =         kfreq * 16
          endif
          if ksubdiv == 9 then          ; 32 note triplet
kfreq     =         (kfreq * 16) + .5*(kfreq * 16)
          endif
          if ksubdiv == 10 then         ; 32nd note
kfreq     =         kfreq * 32
          endif

          if ksubdiv == 11 then         ; 64 note trip
kfreq     =         (kfreq * 32) + .5*(kfreq * 32)
          endif
          if ksubdiv == 12 then         ; 64 note
kfreq     =         kfreq * 64
          endif

          if gkSync == 1 then           ; LFO tempo-synced

kcps1     =         kfreq
; cabbageSetValue "LFO1Freq", kfreq
; cabbageSet ktrg2, "ARangeFreq", "visible", 0

          else
kcps1     =         kcps

kcps1     =         0.1*exp(11.45*kcps1)
          endif

; if chnget:k("Range") == 0 then                  ; LFO, sub-audio
; cabbageSet ktrg, "LFOFreq", "visible", 1
; cabbageSet ktrg, "ARangeFreq", "visible", 0
; else                                        ; audio range
; cabbageSet ktrg, "LFOFreq", "visible", 0
; cabbageSet ktrg, "ARangeFreq", "visible", 1
; kcps1 = kcps2
; endif

; krnd randh 100, .5, 2
; kctf = kctf + (krnd*krndamt)

; Mod LFO
          if gkModShape == 1 then       ; sin
amlfo     lfo       50, kmod, 0
          elseif gkLFO1Shape == 2 then  ; tri
amlfo     lfo       50, kmod, 1
          elseif gkLFO1Shape == 3 then  ; sqr
amlfo     lfo       50, kmod, 2
          elseif gkLFO1Shape == 3 then  ; up saw
amlfo     lfo       50, kmod, 4
          elseif gkLFO1Shape == 3 then  ; down saw
amlfo     lfo       50, kmod, 5
          endif
; amod2frq ntrpol a(1), amlfo, kmod2frq
; amod2ctf ntrpol a(1), amlfo, kmod2ctf
; amod2dpt ntrpol a(1), amlfo, kmod2dpt

; kcps1 = kcps1 + amod2frq

kchange   changed   kplay
          if kchange == 1 then
          reinit    OSC
          endif
          if kbang2 == 1 then
          reinit    OSC
          endif

; if chnget:k("PanFreq") == 0 then
; kcpsp = kcps1
; else
kcpsp     =         kcps1 * .5
; endif

OSC:
; Oscillator
          if gkLFO1Shape == 1 then      ; sin
alfo1     lfo       1, kcps1, 0         ; actual mod lfo
alfo1     =         alfo1 + 1
alfopan   lfo       1, kcpsp, 0         ; pan lfo
          elseif gkLFO1Shape == 2 then  ; tri
alfo1     lfo       1, kcps1, 1
alfo1     =         alfo1 + 1
alfopan   lfo       1, kcpsp, 1
          elseif gkLFO1Shape == 3 then  ; sqr
alfo1     lfo       1, kcps1, 2
alfo1     =         alfo1 + 1
alfopan   lfo       1, kcpsp, 2
          elseif gkLFO1Shape == 4 then  ; upsaw
alfo1     lfo       1, kcps1, 4
alfo1     =         alfo1 * 2
alfopan   lfo       1, kcpsp, 4
alfopan   =         alfopan -0.5
alfopan   =         alfopan * 2
          elseif gkLFO1Shape == 5 then  ; downsaw
alfo1     lfo       1, kcps1, 5
alfo1     =         alfo1 * 2
alfopan   lfo       1, kcpsp, 5
alfopan   =         alfopan -0.5
alfopan   =         alfopan * 2
          endif
          rireturn
; Filter
kctf      =         50*exp(5.991459*ksharp)
; amoddsp diode_ladder alfodsp, kctf, 0
amod      diode_ladder alfo1, kctf, 0
amodpan   diode_ladder alfopan, kctf, 0
; Mix
amodL     =         ainL * amod
amodR     =         ainR * amod
amodL     =         amodL * 0.5
amodR     =         amodR * 0.5
amixL     ntrpol    ainL, amodL, kdw    ; Dry/Wet
amixR     ntrpol    ainR, amodR, kdw    ; Dry/Wet
; Pan

kpanamt   =         kpan * 0.25
amodpan   =         amodpan * 2
amodpL    ntrpol    a(0), amodpan, kpanamt
amodpR    ntrpol    a(1), amodpan, kpanamt
; amm = amixL + amixR
aoutL1, aoutR1 pan2      amixL, amodpL
aoutL2, aoutR2 pan2      amixR, amodpR
aoutL     =         aoutL1 + aoutL2
aoutR     =         aoutR1 + aoutR2

amodflt   =         (amodpan+2)*0.5*(((0.55*kup)-klow)+360)
; amodflt = (amodpan+2)^((kup-klow)/10000)*0.5*((kup-klow)+360)
aoutL3    K35_lpf   aoutL, klow+amodflt, kres*10
aoutR3    K35_lpf   aoutR, klow+amodflt, kres*10
aoutL3    =         aoutL3 * 0.9
aoutR3    =         aoutR3 * 0.9
aoutL3    ntrpol    aoutL, aoutL3, kflt
aoutR3    ntrpol    aoutR, aoutR3, kflt
aoutL3    ntrpol    ainL, aoutL3, kmix
aoutR3    ntrpol    ainR, aoutR3, kmix
          outs      aoutL3*.88, aoutR3*.88
          endin

          instr     2                   ; Waveform Display

          if gkLFO1Shape == 1 then      ; sin
alfodsp   lfo       1, 20, 0            ; display lfo
alfodsp   =         alfodsp + 1
          elseif gkLFO1Shape == 2 then  ; tri
alfodsp   lfo       1, 20, 1
alfodsp   =         alfodsp + 1
          elseif gkLFO1Shape == 3 then  ; sqr
alfodsp   lfo       1, 20, 2
alfodsp   =         alfodsp + 1
          elseif gkLFO1Shape == 4 then  ; upsaw
alfodsp   lfo       1, 20, 4
alfodsp   =         alfodsp * 2
          elseif gkLFO1Shape == 5 then  ; downsaw
alfodsp   lfo       1, 20, 5
alfodsp   =         alfodsp * 2
          endif

ksharp    =         gkSharpness
kctf      =         50*exp(5.991459*ksharp)
amoddsp   diode_ladder alfodsp, kctf, 0
amod      =         amoddsp * .5
; kcps1 = gkcps1
; ktrg changed kcps1

; if ktrg == 1 then
; reinit RESTART
; endif
; RESTART:
; icps = i(kcps1)
; idsp = divz(2, icps, 1)
; idsp = i(kdsp)
          display   amod, .05, 2
; rireturn
          endin
</CsInstruments>
<CsScore>
i 1 0 14
i 2 0 14
e
</CsScore>
</CsoundSynthesizer>
