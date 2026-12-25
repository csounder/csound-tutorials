<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-centroid-sample-hold.csd: The Brightness Becomes a Melody
; Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ktrig     metro     1000
          if (ktrig == 1) then
gkwaveL   init      1                   ; Wave left, 0 to 3
gkwaveR   init      2                   ; Wave right, 0 to 3
gkmix     init      0.7                 ; Mix, 0 to 1
gkreftm   init      0.12                ; Seconds between two looks, 0.02 to 1
gkspread  init      1                   ; Width, 0 to 1
gkbalance init      1                   ; Follow the loudness, 0 to 1

          endif

          endin

          instr     2
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

ifftsize  =         1024
ioverlap  =         ifftsize/4
iwinsize  =         ifftsize

fsig1     pvsanal   ainL, ifftsize, ioverlap, iwinsize, 0
fsig2     pvsanal   ainR, ifftsize, ioverlap, iwinsize, 0
ktrig     metro     1 / gkreftm
          if ktrig == 1 then

kcenter1  pvscent   fsig1
kcenter2  pvscent   fsig2
          endif

          if gkwaveL == 0 then
aoutL     oscili    1, kcenter1, 1
          elseif gkwaveL == 1 then
aoutL     vco2      1, kcenter1, 0, .5
          elseif gkwaveL == 2 then
aoutL     vco2      1, kcenter1, 2, .5
          elseif gkwaveL == 3 then
aoutL     vco2      1, kcenter1, 4, .5
          endif

          if gkwaveR == 0 then
aoutR     oscili    1, kcenter2, 1
          elseif gkwaveR == 1 then
aoutR     vco2      1, kcenter2, 0, .5
          elseif gkwaveR == 2 then
aoutR     vco2      1, kcenter2, 2, .5
          elseif gkwaveR == 3 then
aoutR     vco2      1, kcenter2, 4, .5
          endif

aout1     ntrpol    ainL, aoutL, gkmix
aout2     ntrpol    ainR, aoutR, gkmix

aoutL     =         ((aout1 * gkspread) + (aout2 * (1 - gkspread))) *.5
aoutR     =         ((aout1 * (1-gkspread)) + (aout2 * gkspread))   *.5

          if gkbalance == 1 then
aoutL     balance   aoutL, ainL
aoutR     balance   aoutR, ainR
          endif

aoutL     dcblock2  aoutL
aoutR     dcblock2  aoutR

          outs      aoutL*.32, aoutR*.32
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 1 0 12
i 2 0 12
e
</CsScore>
</CsoundSynthesizer>
