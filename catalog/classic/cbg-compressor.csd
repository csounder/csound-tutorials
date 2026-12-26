<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-compressor.csd: Compressor with a Soft Knee
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by host

; Author: Iain McCurdy (2016,21)

giTabSize =         4096
gidBRange =         90
giTF      ftgen     1, 0, giTabSize, 2, 0  ; used for creating the table
giTF2     ftgen     2, 0, giTabSize, 2, 0  ; used for display

          instr     1
kInGain   init      0                      ; In gain, -36 to 36
kthresh   init      -60                    ; Threshold, -90 to 0
kLowKnee  init      -36                    ; Low knee, -90 to 0
kHighKnee init      -24                    ; High knee, -90 to 0
          chnset    kLowKnee, "LowKneeD"
          chnset    kHighKnee, "HighKneeD"
katt      init      0.01                   ; Attack, 0 to 1
krel      init      0.05                   ; Release, 0 to 1
kratio    init      5                      ; Ratio, 1 to 300
kgain     init      6                      ; Out gain, -36 to 36
klook     init      0.01                   ; Lookahead, 0 to 1

aL        diskin2   "fox.wav", 1, 0, 1     ; the live input
aR        =         aL
; aL diskin2 "/Users/imccurdy/Documents/iainmccurdy.org/CsoundRealtimeExamples/SourceMaterials/Benjamin.wav",1,0,1
; aR=aL
aL        *=        ampdbfs(kInGain)
aR        *=        ampdbfs(kInGain)

          if changed:k(kthresh,kLowKnee,kHighKnee,kratio)==1 then
          reinit    REBUILD_TABLE
          endif
REBUILD_TABLE:
iThrBP    =         gidBRange + i(kthresh)
iBP       =         gidBRange + i(kHighKnee) + ((i(kLowKnee) - i(kHighKnee)) * 0.5)
iv1       =         0
id1       =         (iThrBP/gidBRange)
iv2       =         iThrBP/gidBRange
id2       =         iBP/gidBRange - iv2
iv3       =         iBP/gidBRange
id3       =         (1 - id2 - id1) * i(kratio)
iv4       =         1
giTF      ftgen     1, 0, giTabSize, -7, iv1, id1*giTabSize, 0, 0, iv2, id2*giTabSize, iv3, id3*giTabSize, iv4
          tableicopy 2, 1

          rireturn

          if changed(klook)==1 then        ; if slider is moved...
          reinit    REINIT                 ; ... reinit
          endif
REINIT:
aC_L      compress2 aL, aL, kthresh, kLowKnee, kHighKnee, kratio, katt, krel, i(klook) ; compress both channels
aC_R      compress2 aR, aR, kthresh, kLowKnee, kHighKnee, kratio, katt, krel, i(klook)
aC_L      *=        ampdb(kgain)           ; apply make up gain
aC_R      *=        ampdb(kgain)
          rireturn

kAutogain init      0                      ; Auto gain
kBP       =         kHighKnee - ((kHighKnee - kLowKnee) * 0.5)
kFinal    =         kBP + abs(kBP)/kratio
kMakeUpGain =         ampdbfs(-kFinal)
          if kAutogain==1 then
          else
kMakeUpGain =         1
          endif
aC_L      *=        kMakeUpGain
aC_R      *=        kMakeUpGain
          outs      aC_L, aC_R

; meter
          if metro:k(10)==1 then
          reinit    REFRESH_METER
          endif
REFRESH_METER:
kres1, kres2 init      0
kres1     limit     kres1-0.001, 0, 1
kres1     peak      aL
kres2     limit     kres2-0.001, 0, 1
kres2     peak      aC_L
          rireturn
kres1     lagud     kres1, 0.001, 0.01
kres2     lagud     kres2, 0.001, 0.01
          chnset    kres1, "vMeter1"
          chnset    kres2, "vMeter2"

          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; play instr 1 for 1 week
</CsScore>
</CsoundSynthesizer>
