<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-snareblock.csd: Snare Block
; Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  SnareBlock
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gkswitch  init      0      ; Switch, 0 to 2
gkspton   init      1.001  ; Spring tone, 0.001 to 10.001
gkspq     init      0.251  ; Spring resonance, 0.001 to 4.001
gkspdec   init      1.501  ; Splash, 0.001 to 4.001
gkphil    init      0.1    ; Phil collins, 0.1 to 1
gkbw      init      1550   ; Bandwidth, 0.001 to 5000
gkcenttmp init      0      ; Cents, 0 to 100
gksemi    init      0      ; Semitones, 0 to 12
gkatt     init      0.001  ; Attack, 0.001 to 0.1
gkdec     init      0.04   ; Decay, 0.001 to 0.1
gksus     init      0.009449 ; Sustain, 0 to 0.1
gkrel     init      0.1    ; Release, 0.001 to 0.1
          seed      0

          instr     2

          if gkswitch == 0 then

ifqc      =         cpsmidinn(p4)

ifqc      =         (ifqc*.01) + abs(i(gksemi) +(i(gkcenttmp) * 0.01))

kspton    =         gkspton *.1
kspq      =         max(gkspq, .001)
kspdec    =         gkspdec
kphil     =         gkphil
idur      =         .25
iamp      =         .5
ipanl     =         sqrt(.5)
ipanr     =         sqrt(1-.5)
irez      =         .9+1.3*.1
ispmix    =         1

kdclk     linseg    1, idur-.002, 1, .002, 0
aamp      linseg    1, .2/ifqc, 1, .2/ifqc, 0, idur-.002, 0
aampr     expseg    .1, .002, 1, .2*ifqc, .005

arnd      rand      1, .5, 1
arnd      =         (arnd-.5)*2*aampr

ahp1      rezzy     arnd, 2700*kspton*ifqc, 5*kspq, 1
ahp2      butterbp  arnd, 2000*kspton*ifqc, 500/kspq
ahp3      butterbp  arnd, 5400*kspton*ifqc, 500/kspq
ahp       pareq     ahp1+ahp2*.7+ahp3*.3, 15000, .1, .707, 2

aosc1     vco       1, 400, 2, .999, 1, 1
aosc      =         -aosc1*aamp
aosc2     butterlp  aosc, 12000

asig1     moogvcf   aosc, ifqc, .9*irez
asig2     moogvcf   aosc*.5, ifqc*2.1, .75*irez

aout      =         (asig1+asig2+aosc2*.1+ahp*ispmix)*iamp*kdclk*2
aout      =         aout*iamp

arevL, arevR reverbsc  aout, aout, kphil, 12000

aoutL     =         ((aout - kphil) + arevL)*kdclk
aoutR     =         ((aout - kphil) + arevR)*kdclk

aoutL     butterhp  aoutL, 500
aoutR     butterhp  aoutR, 500

          outs      aoutL*.23, aoutR*.23

          elseif gkswitch == 1 then

imidinn   =         p4
kcent     =         gkcenttmp * 0.01
kcf       =         cpsmidinn(imidinn + gksemi + kcent)

kampenv   madsr     i(gkatt), i(gkdec), i(gksus), i(gkrel)
asig      rand      kampenv
afilt     reson     asig, kcf, gkbw
aout      balance   afilt, asig

          outs      (aout*.8)*.23, (aout*.8)*.23

          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1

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
e
</CsScore>
</CsoundSynthesizer>
