<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-stereo-spreader.csd: Stereo Spreader
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;Luca Pavan's Stereo Enhancer (1999)
; ipan : (0 = left, .5 = center, 1 = right)
; enh : "enhancing" level (0-1) [1=maximum]
          opcode    spreadst, aa, aakk
ainL, ainR, kamp, kenh xin
          setksmps  1
; ipan   = p5  ;panning (0 = left, .5 = center, 1 = right)
ipan      =         0.5
ilev      =         .01                                      ; feedback level
id        =         0                                        ; no delay
icomp     =         1.3                                      ; amplitude compensatory factor

; ch1
; asig1  soundin "test.wav", 0        ;use this line for mono input
; asig2 = asig1                        ;use this line for mono input
; asig1, asig1a soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
asig1     =         ainL
asig1a    =         ainR

afil1     butterbp  asig1, 50, 60
adel1     alpass    afil1, id, ilev
afil2     butterbp  asig1, 200, 240
afil3     butterbp  asig1, 800, 960
adel3     alpass    afil3, id, ilev
afil4     butterbp  asig1, 3200, 3840
afil5     butterbp  asig1, 12800, 15360
adel5     alpass    afil5, id, ilev
; ch2
; asig2a, asig2 soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
asig2a    =         ainL
asig2     =         ainR

afil1a    butterbp  asig2, 50, 60
afil2a    butterbp  asig2, 200, 240
adel2a    alpass    afil2a, id, ilev
afil3a    butterbp  asig2, 800, 960
afil4a    butterbp  asig2, 3200, 3840
adel4a    alpass    afil4a, id, ilev
afil5a    butterbp  asig2, 12800, 15360
aoutch1   =         adel1+afil2+adel3+afil4+adel5
aoutch2   =         afil1a+adel2a+afil3a+adel4a+afil5a
aoutch1m  =         (asig1 * (1 - kenh)) + (aoutch1 * kenh)
; aoutch2m = (asig1 * (1 - kenh)) + (aoutch2 * kenh) ;use this line for mono Input
aoutch2m  =         (asig2 * (1 - kenh)) + (aoutch2 * kenh)  ; use this line for stereo in
aoutL     =         aoutch1m * sqrt(ipan) * kamp * icomp
aoutR     =         aoutch2m * sqrt(1 - ipan) * kamp * icomp

          xout      aoutL, aoutR
          endop

          opcode    spreadst, aa, akk
ain, kamp, kenh xin
          setksmps  1

; ilev  = .01          ;feedback level
ilev      =         .01                                      ; feedback level
ipan      =         0.5
id        =         0                                        ; no delay
icomp     =         1.3                                      ; amplitude compensatory factor

asig1     =         ain
asig2     =         asig1                                    ; use this line for mono input

afil1     butterbp  asig1, 50, 60
adel1     alpass    afil1, id, ilev
afil2     butterbp  asig1, 200, 240
afil3     butterbp  asig1, 800, 960
adel3     alpass    afil3, id, ilev
afil4     butterbp  asig1, 3200, 3840
afil5     butterbp  asig1, 12800, 15360
adel5     alpass    afil5, id, ilev
; ch2
; asig2a, asig2 soundin "C:/Audio/bryan/editg.wav", 0  ;use this line for stereo input
afil1a    butterbp  asig2, 50, 60
afil2a    butterbp  asig2, 200, 240
adel2a    alpass    afil2a, id, ilev
afil3a    butterbp  asig2, 800, 960
afil4a    butterbp  asig2, 3200, 3840
adel4a    alpass    afil4a, id, ilev
afil5a    butterbp  asig2, 12800, 15360
aoutch1   =         adel1+afil2+adel3+afil4+adel5
aoutch2   =         afil1a+adel2a+afil3a+adel4a+afil5a
aoutch1m  =         (asig1 * (1 - kenh)) + (aoutch1 * kenh)
aoutch2m  =         (asig1 * (1 - kenh)) + (aoutch2 * kenh)  ; use this line for mono Input
; aoutch2m = (asig2 * (1 - kenh)) + (aoutch2 * kenh) ;use this line for stereo in
aoutL     =         aoutch1m * sqrt(ipan) * kamp * icomp
aoutR     =         aoutch2m * sqrt(1 - ipan) * kamp * icomp

          xout      aoutL, aoutR
          endop

          instr     1
kwide     init      0.8                                      ; Width, 0 to 1
ain       diskin2   "celloop1.wav", 1, 0, 1
aL, aR    spreadst  ain, .9, kwide
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
