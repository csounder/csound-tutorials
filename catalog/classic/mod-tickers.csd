<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-tickers.csd: Three Kinds of Ticker
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                        ; simple ticking instrument

icps      =         cpspch(p5)               ; oscil pitch
ilfohz    =         p8                       ; repeat envelope frequency
aenvlp    linen     p4, p6, p3, p7           ; overall envelope
agate     oscili    aenvlp, ilfohz, p9       ; repeating envelope
asig      oscili    agate, icps, p10
          outs      asig, asig

          endin

          instr     2                        ; ticking instrument w/ timout/reinit

iamp      =         p4
icps      =         cpspch(p5)
irise     =         p6
idecay    =         p7
ipkhz     =         p8
iamfn     =         p9
isinefn   =         p10
ihzfn     =         p11
ipanfn    =         p12

klfohz    oscil1i   0, ipkhz, p3, ihzfn      ; controls varying lfo freq
kpanfac   oscil1i   0, 1, p3, ipanfn         ; controls dynamic panning
klfohz    init      ipkhz                    ; init for first tick

reinitstart:
ilfodur   =         1/25                     ; tick duration is fixed
kmicro    oscil1i   0, iamp, ilfodur, iamfn  ; envelope for each tick
          timout    0, 1/i(klfohz), resume   ; varying tick rate
          reinit    reinitstart

resume:
          rireturn                           ; end of reinit block

aenvlp    linen     kmicro, irise, p3, idecay
asig      oscili    aenvlp, icps, isinefn
aleft     =         asig * sqrt(kpanfac)
aright    =         asig * sqrt(1-kpanfac)
          outs      aleft, aright

          endin

          instr     3                        ; Version of Instr2 w/Pitch Bend

iamp      =         p4
icps      =         cpspch(p5)
irise     =         p6
idecay    =         p7
ipkhz     =         p8
iamfn     =         p9
isinefn   =         p10
ihzfn     =         p11
ipanfn    =         p12
ibend     =         p13
ibendfn   =         p14

klfohz    oscil1i   0, ipkhz, p3, ihzfn
kpanfac   oscil1i   0, 1, p3, ipanfn
kpbend    oscil1i   0, ibend, p3, ibendfn
klfohz    init      ipkhz

reinitstart:
ilfodur   =         1/25                     ; tick duration is fixed
kmicro    oscil1i   0, iamp, ilfodur, iamfn  ; envelope for each tick
          timout    0, 1/i(klfohz), resume   ; varying tick rate
          reinit    reinitstart

resume:
          rireturn

aenvlp    linen     kmicro, irise, p3, idecay
kcps      =         icps + kpbend * icps
asig      oscili    aenvlp, kcps, isinefn
aleft     =         asig * sqrt(kpanfac)
aright    =         asig * sqrt(1-kpanfac)
          outs      aleft, aright

          endin
</CsInstruments>
<CsScore>
; the individual tick envelope function for instrs 2 & 3
f 1 0 8192 10 1  ; GEN10

; pan control functions
f 2 0 513 5 .0001 33 1 480 .000001

f 3 0 257 7 .5 128 1 129 .25
f 4 0 257 7 0 128 1 129 0

; parms: st dur amp  pch   rise decay lfohz lfofn oscfn
i 1      0  3   .488 13.00 1    2     15    2     1
i 1      +  .   .    .     .    .     20
i 1      +  .   .    .     .    .     25
e

s
; parms: st dur amp   pch   rise decay lfohz amfn oscfn lfohzfn panfn
i 2      0  3   16000 13.00 1    2     15    2    1     3       4
i 2      +  .   .     .     .    .     20
i 2      +  .   .     .     .    .     25

s
; parms: st dur amp   pch   rise decay lfohz amfn oscfn lfohzfn panfn ibend bendfn
i 3      0  3   16000 12.06 1    2     15    2    1     3       4     .25   4
i 3      +  .   .     .     .    .     20
i 3      +  .   .     .     .    .     25
e
</CsScore>
</CsoundSynthesizer>
