<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-five-tempos.csd: A Tape that Runs at Five Speeds
; Bill Alves, Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkInputLvl init      -3                      ; Input level, -90 to 0
gkTempo   init      120                      ; Tempo, 48 to 480
gkBeatMultiply init      3                   ; Beat multiply, 0.1 to 24
gkDryWetMix init      0.99                   ; Dry/wet, 0 to 1
gkVerbLvl init      0.65                     ; Reverb, 0 to 1
gaPVSlooperL init      0
gaPVSlooperR init      0

gaRvbL    init      0
gaRvbR    init      0

giTempo   init      420

          instr     Input

aL        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aR        =         aL
          vincr     gaPVSlooperL, aL * ampdbfs(gkInputLvl)
          vincr     gaPVSlooperR, aR * ampdbfs(gkInputLvl)
          endin

          instr     PVSlooper                ; after Bill Alves
          denorm    gaPVSlooperL, gaPVSlooperR
gaMixIn   =         (gaPVSlooperL + gaPVSlooperR) * .5

kamp      =         2

kChangeTempo changed   gkTempo
kChangeBeatMultiply changed   gkBeatMultiply

          if kChangeTempo = 1 then
          reinit    UPDATE
kChangeTempo =         0
          endif
          if kChangeBeatMultiply = 1 then
          reinit    UPDATE
kChangeBeatMultiply =         0
          endif

UPDATE:
iTempo    =         i(gkTempo)
ibeat     =         60/iTempo
i3beat    =         ibeat*i(gkBeatMultiply)
ip3       =         60
; printk2 iTempo
; printk2 i3beat
          rireturn

kenv1     linseg    0.0001, 3*ibeat, 0.0001, 1, 1, 363*ibeat, 1, 3*ibeat, 0.0001
kenv2     linseg    0.0001, 3*ibeat, 0.0001, 1, 1, 363*ibeat, 1, 4*ibeat, 0.0001

flive     pvsanal   gaMixIn, 1024, 256, 1024, 1

ihandle, ktime pvsbuffer flive, ip3

kdelay5   =         (ktime<i3beat?0 : i3beat+(ktime-i3beat)/1.2)
fdelay5   pvsbufread kdelay5, ihandle

kdelay4   =         (ktime<i3beat?0 : i3beat+(ktime-i3beat)/1.5)
fdelay4   pvsbufread kdelay4, ihandle

kdelay3   =         (ktime<i3beat?0 : i3beat+(ktime-i3beat)/2)
fdelay3   pvsbufread kdelay3, ihandle

kdelay2   =         (ktime<i3beat?0 : i3beat+(ktime-i3beat)/3)
fdelay2   pvsbufread kdelay2, ihandle

kdelay1   =         (ktime<i3beat?0 : i3beat+(ktime-i3beat)/6)
fdelay1   pvsbufread kdelay1, ihandle

aout5a    pvsynth   fdelay5
aout4a    pvsynth   fdelay4
aout3a    pvsynth   fdelay3
aout2a    pvsynth   fdelay2
aout1a    pvsynth   fdelay1

aout5     tone      aout5a, 500
aout4     tone      aout4a, 500
aout3     tone      aout3a, 500
aout2     tone      aout2a, 500
aout1     tone      aout1a, 500

aPVmixL   butterhp  kamp*kenv2*(aout1*0.58) + kamp*kenv1*(aout2*0.28 + aout3*0.72 + aout4*0.14 + aout5*0.86) + (.31*gaMixIn), 65
aPVmixR   butterhp  kamp*kenv2*(aout1*0.42) + kamp*kenv1*(aout2*0.72 + aout3*0.28 + aout4*0.86 + aout5*0.14) + (.31*gaMixIn), 65

kDryWetMix =         gkDryWetMix

aDryWetMixL ntrpol    gaPVSlooperL, aPVmixL, kDryWetMix
aDryWetMixR ntrpol    gaPVSlooperR, aPVmixR, kDryWetMix

          outs      (aDryWetMixL*3)*.27, (aDryWetMixR*3)*.27

          vincr     gaRvbL, aDryWetMixL*gkVerbLvl
          vincr     gaRvbR, aDryWetMixR*gkVerbLvl
          clear     gaPVSlooperL, gaPVSlooperR

          endin

          instr     Reverb
          denorm    gaRvbL, gaRvbR
aL, aR    reverbsc  gaRvbL, gaRvbR, .95, 5000
          outs      aL*.27, aR*.27
          clear     gaRvbL, gaRvbR
          endin
</CsInstruments>
<CsScore>
i "Input"     0 24
i "PVSlooper" 0 24
i "Reverb"    0 24
e
</CsScore>
</CsoundSynthesizer>
