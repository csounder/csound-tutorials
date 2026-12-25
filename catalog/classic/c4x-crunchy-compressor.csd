<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-crunchy-compressor.csd: Crunchy Dynamics
; Michael Johnson. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10

gkthresh  init      0
gkhknee   init      60                      ; Knee, upper end, 48 to 90
gklknee   init      48                      ; Knee, lower end, 30 to 60
gkratio   init      6                       ; Ratio, 1 to 20
gkatt     init      0.005                   ; Attack, 0.001 to 0.1
gkrel     init      0.08                    ; Release, 0.01 to 1
gklook    init      0.02
gkcrunch  init      0.6                     ; Crunch, 0 to 1
gkgain    init      3                       ; Gain, 1 to 8

          endin

          instr     1                       ; crunchy comp / expander

aL, aR    diskin2   "808loop.wav", 1, 0, 1  ; the drums

acL       =         aL*.5
acR       =         aR*.5
kthresh   =         gkthresh
khknee    =         gkhknee
klknee    =         gklknee
kratio    =         gkratio
katt      =         gkatt
krel      =         gkrel
ilook     =         i(gklook)

acompL    compress  aL, acL, kthresh, khknee, klknee, kratio, katt, krel, ilook
acompR    compress  aR, acR, kthresh, khknee, klknee, kratio, katt, krel, ilook

aNCcompL  =         acompL*(1-gkcrunch)*gkgain
aNCcompR  =         acompR*(1-gkcrunch)*gkgain

aCcompL   =         tanh(acompL*gkgain*gkcrunch)
aCcompR   =         tanh(acompR*gkgain*gkcrunch)

; aoutL limit aNCcompL+aCcompL, 0, 32000
; aoutR limit aNCcompR+aCcompR, 0, 32000

aoutL     =         aNCcompL+aCcompL
aoutR     =         aNCcompR+aCcompR

          outs      aoutL*.45, aoutR*.45

          endin
</CsInstruments>
<CsScore>
i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
