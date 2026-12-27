<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-delayed.csd: Delayed: Echoes with Everything
; Kevin Welsh. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkTestL   init      0    ; In out: Test L
gkTestR   init      0    ; In out: Test R
gkTestSt  init      0    ; In out: Test st
gkBypass  init      0    ; In out: OL
gkMono    init      0    ; In out: On
gkSend    init      0    ; In out: Send, -90 to 30
gkReturn  init      0    ; In out: Rturn, -90 to 30
gkDrywet  init      0    ; In out: Dry/wet, -1 to 1
gkBalance init      0    ; In out: Balance, -1 to 1
gkMode    init      1    ; Delay: Time mode, 1 to 3: Time in Sec | Beats | Taps per Beat
gkTempomode init      1  ; Delay: BPM, 1 to 2: Host DAW | Internal
gkFeedback init      60  ; Delay: Feedback %, 0 to 150
gkLink    init      0    ; Delay: Link L+R
gkPong    init      0    ; Delay: Ping pong
gkSwap    init      0    ; Delay: Swap L+R
gkSmooth  init      0    ; Delay: Smooth
gkClear   init      0    ; Delay: Clear feedback
gkHpfmode init      1    ; Highpass: Mode, 1 to 2
gkHpffreq init      10   ; Highpass: Frequency, 10 to 15000
gkHpfg    init      0    ; Highpass: Gain, -10 to 10
gkHpfq    init      0.5  ; Highpass: Q/res, 0.01 to 1
gkHpfdepth init      1   ; Highpass: Depth, 0 to 8
gkLpfmode init      1    ; Lowpass: Mode, 1 to 2
gkLpffreq init      15000 ; Lowpass: Frequency, 10 to 15000
gkLpfg    init      0    ; Lowpass: Gain, -10 to 10
gkLpfd    init      0    ; Lowpass: Distort, 0 to 1
gkLpfq    init      0.5  ; Lowpass: Q/res, 0.01 to 1
gkLpfdepth init      1   ; Lowpass: Depth, 0 to 8
gkTempo   init      60   ; Delay: Tempo, 40 to 240
gkDelayTL init      0.5  ; Delay: L, 0.001 to 6
gkDelayTR init      0.5  ; Delay: R, 0.001 to 6
gkDelayBL init      0.5  ; Delay: L 2, 0.25 to 4
gkDelayBR init      0.5  ; Delay: R 2, 0.25 to 4
gkDelayPBL init      2   ; Delay: L 3, 1 to 16
gkDelayPBR init      2   ; Delay: R 3, 1 to 16
; #define DEBUG #1#

; headroom before OL lights and clipping is applied

; amount of portk on delay time if smooth is enabled

; Default BPM only used when host provides no BPM, or invalid BPM based on defined min/max

; Do not adjust these definitions

; These are modes for multifilt UDO

; these are used to convert combobox values to multifilt values
; they should match the order of HPF_MENU and LPF_MENU, remember 0 isn't used!
gihpfval[] fillarray 0, 0, 1, 4, 9, 3, 6, 7, 10, 14, 15, 16, 11
gilpfval[] fillarray 0, 0, 2, 5, 8, 3, 6, 7, 13, 10, 14, 15, 16, 12

; opcode to clip to a certain level and report back if clipped
          opcode    quickclip, ak, aj
asig0, icliplev0 xin
asig      =         asig0
icliplev  =         icliplev0
kclip     rms       asig

          if (icliplev<0) then
icliplev  =         db(-.5)
          endif

          if (kclip>=icliplev) then
kclip     =         1
          else
kclip     =         0
          endif

asig      limit     asig, -1*icliplev, icliplev

          xout      asig, kclip
          endop

; stereo version of opcode calls mono version
          opcode    quickclip, aak, aaj
asigL0, asigR0, icliplev xin
asigL     =         asigL0
asigR     =         asigR0
asigL, kclipL quickclip asigL, icliplev
asigR, kclipR quickclip asigR, icliplev
kclip     =         kclipL==1 || kclipR==1 ? 1 : 0
          xout      asigL, asigR, kclip
          endop

; flexible recursive filter
          opcode    multifilt, aa, aakkkkp
asigL0, asigR0, kmode, kfreq, kq, kgain, iloops xin
asigL     =         asigL0
asigR     =         asigR0

          if (iloops==0) then
          goto filt_skip
          endif

          if (kmode==4) then
asigL     butterhp  asigL, kfreq
asigR     butterhp  asigR, kfreq
          elseif (kmode==5) then
asigL     butterlp  asigL, kfreq
asigR     butterlp  asigR, kfreq
          elseif (kmode==6) then
asigL     butterbp  asigL, kfreq, abs(kq-1)*(kfreq/2)
asigR     butterbp  asigR, kfreq, abs(kq-1)*(kfreq/2)
          elseif (kmode==7) then
asigL     butterbr  asigL, kfreq, abs(kq-1)*(kfreq/2)
asigR     butterbr  asigR, kfreq, abs(kq-1)*(kfreq/2)
          elseif (kmode==1) then
asigL     pareq     asigL, kfreq, kgain, max(kq, .01), 1
asigR     pareq     asigR, kfreq, kgain, max(kq, .01), 1
          elseif (kmode==2) then
asigL     pareq     asigL, kfreq, kgain, max(kq, .01), 2
asigR     pareq     asigR, kfreq, kgain, max(kq, .01), 2
          elseif (kmode==3) then
asigL     pareq     asigL, kfreq, kgain, max(kq, .01), 0
asigR     pareq     asigR, kfreq, kgain, max(kq, .01), 0
          elseif (kmode==11) then
asigL     rezzy     asigL, kfreq, (kq*99)+1, 1
asigR     rezzy     asigR, kfreq, (kq*99)+1, 1
          elseif (kmode==12) then
asigL     rezzy     asigL, kfreq, (kq*99)+1, 0
asigR     rezzy     asigR, kfreq, (kq*99)+1, 0
          elseif (kmode==10) then
asigL     moogladder asigL, kfreq, kq
asigR     moogladder asigR, kfreq, kq
          elseif (kmode==9) then
asigL     atone     asigL, kfreq
asigR     atone     asigR, kfreq
          elseif (kmode==8) then
asigL     tone      asigL, kfreq
asigR     tone      asigR, kfreq
          elseif (kmode==13) then
asigL     lpf18     asigL, kfreq, kq, kgain
asigR     lpf18     asigR, kfreq, kq, kgain
          elseif (kmode==14) then
asigL     reson     asigL, kfreq, abs(kq-1)*(kfreq/2), 1
asigR     reson     asigR, kfreq, abs(kq-1)*(kfreq/2), 1
          elseif (kmode==15) then
asigL     resonr    asigL, kfreq, abs(kq-1)*(kfreq/2), 1
asigR     resonr    asigR, kfreq, abs(kq-1)*(kfreq/2), 1
          elseif (kmode==16) then
asigL     resonz    asigL, kfreq, abs(kq-1)*(kfreq/2), 1
asigR     resonz    asigR, kfreq, abs(kq-1)*(kfreq/2), 1
          endif

          if (iloops<=1) then
          kgoto filt_skip
          else
asigL, asigR multifilt asigL, asigR, kmode, kfreq, kq, kgain, iloops-1
          endif
filt_skip:
          xout      asigL, asigR
          endop

; sets controls for filters
          opcode    multifiltvis, 0, kS
kmode, Sprefix xin

          if changed(kmode)==1 then
; show freq
Sbuf      sprintfk  "visible(%d)", kmode==0 ? 0 : 1
          chnset    Sbuf, sprintfk("%sf_c", Sprefix)
          chnset    Sbuf, sprintfk("%sdepth_c", Sprefix)
; show q/res
Sbuf      sprintfk  "visible(%d)", \
                      kmode==1 || kmode==2 || kmode==3 || kmode==6 || kmode==7 || kmode==12 || kmode==11 || kmode==10 || kmode==13 || kmode==14 || kmode==15 || kmode==16 ? 1 : 0
          chnset    Sbuf, sprintfk("%sq_c", Sprefix)
; show gain
Sbuf      sprintfk  "visible(%d)", kmode==1 || kmode==2 || kmode==3 ? 1 : 0
          chnset    Sbuf, sprintfk("%sg_c", Sprefix)
; show distortion
Sbuf      sprintfk  "visible(%d)", kmode==13 ? 1 : 0
          chnset    Sbuf, sprintfk("%sd_c", Sprefix)
; maybe make reseting filters when changed a selectable option in the future?
; reset depth when filter changes for safety?
; chnset k(1), sprintfk("%sdepth",Sprefix)
; set defaults for q/res
; ktemp = kmode==13 ? .2 : .7
; chnset ktemp, sprintf("%sq",Sprefix)
          chnset    sprintfk("show(%d), pos(1, 1)", kmode==12 ? 1 : 0), "rezzy-popup"
          chnset    sprintfk("text(m: %d)", kmode), "debug"
          endif
          endop

; initialize non-0 variables in case widgets don't reload properly
          chnset    1, "mode"
          chnset    1, "tempomode"
          chnset    1, "hpfmode"
          chnset    1, "lpfmode"
          chnset    1, "hpfdepth"
          chnset    1, "lpfdepth"
          chnset    10, "hpffreq"
          chnset    15000, "lpffreq"
          chnset    .5, "hpfq"
          chnset    .5, "lpfq"
          chnset    .5, "delayTL"
          chnset    .5, "delayTR"
          chnset    .5, "delayBL"
          chnset    .5, "delayBR"
          chnset    2, "delayPBL"
          chnset    2, "delayPBR"
          chnset    60, "feedback"
          chnset    60, "tempo"

; main instrument
          instr     1
ktestL    =         gkTestL
ktestR    =         gkTestR
ktestSt   =         gkTestSt
kbypass   =         gkBypass
kmono     =         gkMono
ksend     =         ampdb(gkSend)
kreturn   =         ampdb(gkReturn)
kdrywet   =         gkDrywet
kbalance  =         gkBalance

; read most of the delay widgets (time comes later)
kmode     =         gkMode
ktempomode =         gkTempomode
kfb       =         gkFeedback*.01
klink     =         gkLink
kpong     =         gkPong
kswap     =         gkSwap
ksmooth   =         gkSmooth
kclear    =         gkClear

; read hpf filter widgets
khpfmode  =         gkHpfmode
khpffreq  =         gkHpffreq
khpfgain  =         gkHpfg
khpfgain  ampdb     khpfgain
khpfq     =         gkHpfq
khpfdepth =         gkHpfdepth

; read lpf filter widgets
klpfmode  =         gkLpfmode
klpffreq  =         gkLpffreq
klpfgain  =         gkLpfg
klpfdist  =         gkLpfd
klpfgain  ampdb     klpfgain
klpfq     =         gkLpfq
klpfdepth =         gkLpfdepth

; Determine beat tempo based on tempomode
          if (ktempomode==1) then
kBPM      chnget    "HOST_BPM"
          else
kBPM      =         gkTempo
          endif

; Adjust for Min/Max
          if (kBPM<40) || (kBPM>280) then
kBPM      =         60
          endif

; Beat time in seconds
kBtime    =         60/kBPM

; Read delay time widgets based off mode
          if (kmode==1) then
kdelL     =         gkDelayTL
kdelR     =         gkDelayTR
          elseif (kmode==2) then
kdelL     =         gkDelayBL
kdelR     =         gkDelayBR
          elseif (kmode==3) then
kdelL     =         gkDelayPBL
kdelR     =         gkDelayPBR
          endif

; Adjust widgets if linked
          if (klink==1) then
          if changed(kdelL)==1 then
          if kmode==1 then
          chnset    kdelL, "delayTR"
          elseif kmode==2 then
          chnset    kdelL, "delayBR"
          elseif kmode==3 then
          chnset    kdelL, "delayPBR"
          endif
          elseif changed(kdelR)==1 then
          if kmode==1 then
          chnset    kdelR, "delayTL"
          elseif kmode==2 then
          chnset    kdelR, "delayBL"
          elseif kmode==3 then
          chnset    kdelR, "delayPBL"
          endif
          endif
          endif

; Adjust delay time for tempo as needed
          if (kmode==2) then
kdelL     =         kdelL*kBtime
kdelR     =         kdelR*kBtime
          elseif (kmode==3) then
kdelL     =         kBtime/kdelL
kdelR     =         kBtime/kdelR
          endif

; metro for tap lights, can't update much faster than 10hz anyway
kmL       metro     min(1/kdelL, 10)
kmR       metro     min(1/kdelR, 10)

; flash the tap lights in time with the delay
          if changed(kmL)==1 then
          chnset    sprintfk("value(%d)", kmL==0 ? 1 : 0), "tapl-c"
          if (klink==1) then
          chnset    sprintfk("value(%d)", kmL==0 ? 1 : 0), "tapr-c"
          endif
          endif
; only flash right tap if not linked
          if changed(kmR)==1 && (klink==0) then
          chnset    sprintfk("value(%d)", kmR==0 ? 1 : 0), "tapr-c"
          endif

; adjust for milliseconds
kdelL     =         kdelL*1000
kdelR     =         kdelR*1000

; Calculate max delay time, the last number is the max number allowed in the "delayB" widgets
init_maxdel:
imaxdeltime =         (60/40)*1000*4

; handle gui changes here
          if changed(kmono)==1 then
; waiting for ternary string comparisons bug in csound
; chnset sprintfk("text(%s)", kmono==1 ? "Mono L+R" : "Stereo In"),"mono-c"
; update mono labels
          if (kmono==1) then
Sbuf      strcpyk   "text(\"Mono L+R\")"
          else
Sbuf      strcpyk   "text(\"Stereo In\")"
          endif
          chnset    Sbuf, "mono-c"
          endif

; update bypassed labels and turn off effect plants
          if changed(kbypass)==1 then
          if (kbypass==1) then
Sbuf      strcpyk   "text(\"Bypassed\")"
Sbuf2     strcpyk   "visible(0)"
          else
Sbuf      strcpyk   "text(\"Bypass\")"
Sbuf2     strcpyk   "visible(1)"
          endif
          chnset    Sbuf, "bypass-c"
          chnset    Sbuf2, "delay-c"
          chnset    Sbuf2, "hpf-c"
          chnset    Sbuf2, "lpf-c"
          endif

; Change visible time controls based on mode and tempomode
          if changed(kmode, ktempomode)==1 then
          chnset    strcpyk("popuptext(test)"), "clip-c"
          chnset    sprintfk("visible(%d)", kmode==1 ? 1 : 0), "TimeL"
          chnset    sprintfk("visible(%d)", kmode==1 ? 1 : 0), "TimeR"
          chnset    sprintfk("visible(%d)", kmode==1 ? 0 : 1), "tempotest"
          chnset    sprintfk("visible(%d)", kmode==1 ? 0 : 1), "tempolabel"

          chnset    sprintfk("visible(%d)", kmode==2 ? 1 : 0), "BeatL"
          chnset    sprintfk("visible(%d)", kmode==2 ? 1 : 0), "BeatR"

          chnset    sprintfk("visible(%d)", kmode==3 ? 1 : 0), "PerBeatL"
          chnset    sprintfk("visible(%d)", kmode==3 ? 1 : 0), "PerBeatR"
          endif

; change visible tempo controls based on mode, tempomode, and tempo
          if changed(kmode,ktempomode,kBPM)==1 then
          chnset    sprintfk("visible(%d) text(%5.2f)", kmode!=1 && ktempomode==1 ? 1 : 0, kBPM), "hosttempo"
          chnset    sprintfk("visible(%d)", kmode!=1 && ktempomode==2 ? 1 : 0), "tempobox"
          endif

; convert filter modes from combobox to multifilt values
ktmp      =         gihpfval[khpfmode]
khpfmode  =         ktmp
ktmp      =         gilpfval[klpfmode]
klpfmode  =         ktmp

; set widgets visibility based off mode
          multifiltvis khpfmode, "hpf"
          multifiltvis klpfmode, "lpf"

; start processing audio
; init feedback
afbL      init      0
afbR      init      0

; Handle Inputs
asrcL     diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_1   =         asrcL
asrcR     diskin2   "drumloop.aif", 1, 0, 1 ; THE LIVE INPUT
aOwnR_2   =         asrcR

; keep a true dry copy for bypass
adryL     =         asrcL
adryR     =         asrcR

; Mono input collapse
          if (kmono==1) then
asrcL     =         (asrcL+asrcR)*.5
asrcR     =         asrcL
          endif

; check for and display input clipping
asrcL, asrcR, kclip quickclip asrcL, asrcR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "in-clip-c"
          endif

; Smooth delay time changes if enabled
          if (ksmooth==1) then
kdelL     port      kdelL, .3
adelTL    interp    kdelL
kdelR     port      kdelR, .3
adelTR    interp    kdelR
          else
adelTL    =         kdelL
adelTR    =         kdelR
          endif

; Delay the signal with feedback
asigL     vdelay3   (asrcL*ksend)+afbL, adelTL, imaxdeltime
asigR     vdelay3   (asrcR*ksend)+afbR, adelTR, imaxdeltime

; reinit if filter depth changes
          if changed(khpfdepth)==1 then
          reinit    hpfinit
          endif
hpfinit:
idepth    =         i(khpfdepth)
; run filter
asigL, asigR multifilt asigL, asigR, khpfmode, khpffreq, khpfq, khpfgain, idepth

; set gain to dist value if LPF18
klpfgain  =         klpfmode==13 ? klpfdist : klpfgain

; reinit if filter depth changes
          if changed(klpfdepth)==1 then
          reinit    lpfinit
          endif
lpfinit:
idepth    =         i(klpfdepth)
; run filter
asigL, asigR multifilt asigL, asigR, klpfmode, klpffreq, klpfq, klpfgain, idepth

; PingPong feedback if enabled
          if (kpong==0) then
afbL      =         asigL*kfb
afbR      =         asigR*kfb
          else
afbR      =         asigL*kfb
afbL      =         asigR*kfb
          endif

; Clear feedback while button is held
          if (kclear==1) then
afbL      =         0
afbR      =         0
          endif

; Swap channels if needed
          if (kswap==1) then
atmpL     =         asigL
asigL     =         asigR
asigR     =         atmpL
          endif

; apply return gain
asigL     =         asigL*kreturn
asigR     =         asigR*kreturn

asigL     =         (asrcL*min((-1*kdrywet)+1, 1))+(asigL*min((kdrywet+1), 1))
asigR     =         (asrcR*min((-1*kdrywet)+1, 1))+(asigR*min((kdrywet+1), 1))

asrcL     =         (asigL*abs((kbalance-1)*.5 ))+(asigR*max(0, (kbalance*-.5)))
asrcR     =         (asigR*abs((kbalance+1)*.5))+(asigL*max(0, (kbalance*.5)))

; check for and display output clipping
asigL, asigR, kclip quickclip asrcL, asrcR
          if changed(kclip)==1 then
          chnset    sprintfk("value(%d)", kclip==1 ? 1 : 0), "clip-c"
          endif

; smooth bypass swap to avoid clicks
kbypass   port      kbypass, .03
abypass   interp    kbypass
asigL     =         (adryL*abypass)+(asigL*(1-abypass))
asigR     =         (adryR*abypass)+(asigR*(1-abypass))

          outs      asigL, asigR
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
