<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-compresssidechain.csd: Compressor with a Side Chain
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; based on Iain McCurdy's Compress effect

          instr     1
a1        diskin2   "fox.wav", 1, 0, 1      ; the live input
a3, a4    diskin2   "808loop.wav", 1, 0, 1  ; the side chain: it is louder, the voice gets softer
kthresh   =         0
kLowKnee  init      48                      ; Low knee, 0 to 120
kHighKnee init      60                      ; High knee, 0 to 120
katt      init      0.01                    ; Attack, 0 to 1
krel      init      0.05                    ; Release, 0 to 1
kratio    init      10                      ; Ratio, 1 to 300
kgain     init      0                       ; Gain, -36 to 36
kbeat     init      0.3                     ; Beat level, 0 to 1
aC        compress  a1, a3, kthresh, kLowKnee, kHighKnee, kratio, katt, krel, 0.01
aC        *=        ampdbfs(kgain)          ; make-up gain
          outs      aC + a3*kbeat, aC + a3*kbeat
          endin
</CsInstruments>
<CsScore>
i 1 0 40  ; play instr 1 for 1 week
</CsScore>
</CsoundSynthesizer>
