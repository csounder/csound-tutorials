<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-tube-warmth.csd: Tube Warmth
; Kevin Welsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    tap_tubewarmth, a, akk

          setksmps  1

ain, kdrive, kblend xin

kdrive    limit     kdrive, 0.1, 10
kblend    limit     kblend, -10, 10

kprevdrive init      0
kprevblend init      0

krdrive   init      0
krbdr     init      0
kkpa      init      0
kkpb      init      0
kkna      init      0
kknb      init      0
kap       init      0
kan       init      0
kimr      init      0
kkc       init      0
ksrct     init      0
ksq       init      0
kpwrq     init      0

          if (kprevdrive != kdrive || kprevblend != kblend) then

krdrive   =         12.0 / kdrive                           ;
krbdr     =         krdrive / (10.5 - kblend) * 780.0 / 33.0 ;

kkpa      =         2.0 * (krdrive*krdrive) - 1.0
          if (kkpa > 0.000000001) then
kkpa      =         sqrt(kkpa)
          elseif (kkpa < 0.000000001) then
kkpa      =         sqrt(-kkpa)
          else
kkpa      =         0
          endif
kkpa      =         kkpa + 1.0                              ;

kkpb      =         (2.0 - kkpa) / 2.0                      ;
kap       =         ((krdrive*krdrive) - kkpa + 1.0) / 2.0  ;

kkc       =         2.0 * (krdrive*krdrive) - 1.0
          if (kkc > 0.000000001) then
kkc       =         sqrt(kkc)
          elseif (kkc < 0.000000001) then
kkc       =         sqrt(-kkc)
          else
kkc       =         0
          endif
kkc       =         2.0 * kkc - 2.0 * krdrive * krdrive
          if (kkc > 0.000000001) then
kkc       =         sqrt(kkc)
          elseif (kkc < 0.000000001) then
kkc       =         sqrt(-kkc)
          else
kkc       =         0
          endif

kkc       =         kkpa / kkc

ksrct     =         (0.1 * sr) / (0.1 * sr + 1.0)           ;
ksq       =         kkc*kkc + 1.0

kknb      =         ksq
          if (kknb > 0.000000001) then
kknb      =         sqrt(kknb)
          elseif (kknb < 0.000000001) then
kknb      =         sqrt(-kknb)
          else
kknb      =         0
          endif
kknb      =         -1.0 * krbdr / kknb

kkna      =         ksq
          if (kkna > 0.000000001) then
kkna      =         sqrt(kkna)
          elseif (kkna < 0.000000001) then
kkna      =         sqrt(-kkna)
          else
kkna      =         0
          endif
kkna      =         2.0 * kkc * krbdr / kkna

kan       =         krbdr*krbdr / ksq

kimr      =         2.0 * kkna + 4.0 * kan - 1.0
          if (kimr > 0.000000001) then
kimr      =         sqrt(kimr)
          elseif (kimr < 0.000000001) then
kimr      =         sqrt(-kimr)
          else
kimr      =         0
          endif
kimr      =         2.0 * kknb + kimr

kpwrq     =         2.0 / (kimr + 1.0)

kprevdrive =         kdrive
kprevblend =         kblend

          endif

aprevmed  init      0
amed      init      0
aprevout  init      0

kin       downsamp  ain

          if (kin >= 0.0) then
kmed      =         kap + kin * (kkpa - kin)
          if (kmed > 0.000000001) then
kmed      =         sqrt(kmed)
          elseif (kmed < 0.000000001) then
kmed      =         sqrt(-kmed)
          else
kmed      =         0
          endif
amed      =         (kmed + kkpb) * kpwrq
          else
kmed      =         kap - kin * (kkpa + kin)
          if (kmed > 0.000000001) then
kmed      =         sqrt(kmed)
          elseif (kmed < 0.000000001) then
kmed      =         sqrt(-kmed)
          else
kmed      =         0
          endif
amed      =         (kmed + kkpb) * kpwrq * -1
          endif

aout      =         ksrct * (amed - aprevmed + aprevout)

kout      downsamp  aout
kmed      downsamp  amed

          if (kout < -1.0) then
aout      =         -1.0
kout      =         -1.0
          endif

kout      =         ((kout > 0.000000001 || kout < -0.000000001) ? kout : 0)
kmed      =         ((kmed > 0.000000001 || kmed < -0.000000001) ? kmed : 0)

aprevmed  =         kmed
aprevout  =         kout

          xout      aout

          endop

; opcode to clip to a certain level and report back if clipped
          opcode    quickclip, ak, aj
asig, icliplev xin

          if (icliplev<0) then
icliplev  =         .99
          endif

; pre limiting here helps catch clipping on extreme amps
asig      limit     asig, -1.125*icliplev, icliplev*1.125
kclip     rms       asig

          if (kclip>=icliplev) then
kclip     =         1
          else
kclip     =         0
          endif

          xout      asig, kclip
          endop

; stereo version of quickclip calls mono version
          opcode    quickclip, aak, aaj
asigL, asigR, icliplev xin
asigL, kclipL quickclip asigL, icliplev
asigR, kclipR quickclip asigR, icliplev
kclip     =         kclipL==1 || kclipR==1 ? 1 : 0
          xout      asigL, asigR, kclip
          endop

          instr     1

ktest     init      0                                       ; Test

kmono     init      0                                       ; Mono
kbypass   init      0                                       ; OL
kpregain  =         ampdb(0)
kpostgain =         ampdb(0)
kdrywet   init      1                                       ; Dry/wet, -1 to 1
kbalance  init      0                                       ; Balance, -1 to 1

kdrive    init      0                                       ; Tube warmth: Drive, 0 to 10
kblend    init      0                                       ; Tube warmth: Blend, -10 to 10

; change bypass text
          if changed(kbypass)==1 then
          if (kbypass==1) then
Sbuf      strcpyk   "text(\"Bypassed\")"
Sbuf2     strcpyk   "visible(0)"
          else
Sbuf      strcpyk   "text(\"Bypass\")"
Sbuf2     strcpyk   "visible(1)"
          endif
          chnset    Sbuf, "bypass-c"
          chnset    Sbuf2, "tube-c"
          endif

; change mono/stereo text
          if changed(kmono)==1 then
          if (kmono==1) then
Sbuf      strcpyk   "text(\"Mono L+R\")"
          else
Sbuf      strcpyk   "text(\"Stereo In\")"
          endif
          chnset    Sbuf, "mono-c"
          endif

; handle audio inputs
ainL      diskin2   "fox.wav", 1, 0, 1                      ; the live input
ainR      diskin2   "fox.wav", 1, 0, 1                      ; the live input

          if ktest==1 then
ainL      oscil     .75, 440
; ainL        diskin "fox.wav", 1, 0, 1
ainR      =         ainL
; ainL, ainR diskin "stereotest.wav", 1, 0, 1
          endif
          igoto test_init
          kgoto init_skip
test_init:
Sbuf      strcpyk   "visible(1)"
          chnset    Sbuf, "test-c"
          chnset    Sbuf, "debug"

init_skip:

; mono collapse
          if kmono==0 then
asigL     =         ainL
asigR     =         ainR
          else
asigL     =         (ainL+ainR)*.5
asigR     =         asigL
          endif

; apply pregain
asrcL     =         asigL*kpregain
asrcR     =         asigR*kpregain

; check for and display input clipping
asigL, asigR, kclip quickclip asrcL, asrcR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "in-clip-c"
          endif

; run tap_tubewarmth
asigL     tap_tubewarmth asigL, kdrive, kblend
asigR     tap_tubewarmth asigR, kdrive, kblend

; apply postgain
asigL     =         asigL*kpostgain
asigR     =         asigR*kpostgain
asrcL     =         asrcL*kpostgain
asrcR     =         asrcR*kpostgain

; dry/wet balance snippet
asigL     =         (asrcL*abs((kdrywet*.5)-.5))+ ( asigL*((kdrywet*.5)+.5))
asigR     =         (asrcR*abs((kdrywet*.5)-.5))+ ( asigR*((kdrywet*.5)+.5))

; stereo balance snippet
abalL     =         (asigL*abs((kbalance-1)*.5 ))+(asigR*max(0, (kbalance*-.5)))
abalR     =         (asigR*abs((kbalance+1)*.5))+(asigL*max(0, (kbalance*.5)))

; check for and display output clipping
asigL, asigR, kclip quickclip abalL, abalR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "clip-c"
          endif

; smooth bypass swap to avoid clicks
kbypass   port      kbypass, .005
abypass   interp    kbypass
asigL     =         (ainL*abypass)+(asigL*(1-abypass))
asigR     =         (ainR*abypass)+(asigR*(1-abypass))

          outs      asigL, asigR
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 0 36
</CsScore>
</CsoundSynthesizer>
