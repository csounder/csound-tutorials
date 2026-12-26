<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-jagwani-spectral.csd: Spectral Effects
; Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

gih       init      0
gkt       init      0
gkrandrate init      0

giFFTVals[] fillarray 128, 256, 512, 1024, 2048

          instr     1

kFFTChoice init      5     ; FFT choice, 1 to 5: 128 | 256 | 512 | 1024 | 2048
kFFTSize  =         giFFTVals[kFFTChoice-1]
kFFTSize  init      1024

ktest     chnget    "test"

kgain     init      0.7    ; Gain, 0 to 1
ibuflen   chnget    "BufferLength"
gkrandrate init      0     ; Random rate, 0 to 10
kFFTindex chnget    "FFTindex"
kmix      init      1      ; Mix, 0 to 1
kscale    init      1      ; Pitch shift, 0 to 4
kspeed    init      1      ; Speed, 0 to 4
kfeedback init      0      ; Feedback, 0 to 1.5
kPhOffsetL init      0     ; Offset L, 0 to 1
kPhOffsetR init      0.1   ; Offset R, 0 to 1
ktrig     init      0      ; Freeze
kfreezerate init      1    ; Freeze rate, 0 to 5
kdelayL   init      0      ; Delay: L, 0 to 5
kdelayR   init      0      ; Delay: R, 0 to 5
kmin1     init      125    ; Set 1: Minimum frequency, 40 to 20000
kmax1     init      1000   ; Set 1: Maximum frequency, 40 to 20000
kmin2     init      1000   ; Set 2: Minimum frequency, 40 to 20000
kmax2     init      4000   ; Set 2: Maximum frequency, 40 to 20000
kmin3     init      4000   ; Set 3: Minimum frequency, 40 to 20000
kmax3     init      10000  ; Set 3: Maximum frequency, 40 to 20000
kpreset   chnget    "Preset"
kblurtime init      0      ; Blur time, 0 to 1.3
kminL     init      100    ; Minimum L, 40 to 20000
kminR     init      100    ; Minimum R, 40 to 20000
kmaxL     init      20000  ; Maximum L, 40 to 20000
kmaxR     init      20000  ; Maximum R, 40 to 20000
kBPM      chnget    "HOST_BPM"
kBPM      init      120
kbtime    =         60/kBPM
ktimvalL  init      1      ; LFO time value, 1 to 6: 1/32 | 1/16 | 1/8 | 1/4 | 1/2 | 1
ksync     init      0      ; Sync

          if (ktimvalL==1) then
kvalL     =         kbtime/8
          elseif (ktimvalL==2) then
kvalL     =         kbtime/4
          elseif (ktimvalL==3) then
kvalL     =         kbtime/2
          elseif (ktimvalL==4) then
kvalL     =         kbtime
          elseif (ktimvalL==5) then
kvalL     =         kbtime*2
          elseif (ktimvalL==6) then
kvalL     =         kbtime*4
          endif

ibuflen   init      4
aFB       init      0
kPhOffsetL init      0
kPhOffsetR init      0

alive1    diskin2   "fox.wav", 1, 0, 1 ; the live input
alive2    =         alive1
alive     =         alive1 + alive2

ain       =         alive*0.5

          if changed:k(kFFTSize, kpreset)==1 then
          reinit    RESTART
          endif
RESTART:
iFFTSize  =         i(kFFTSize)

fsig      pvsanal   ain + aFB, iFFTSize, iFFTSize/4, iFFTSize, 1
gih, gkt  pvsbuffer fsig, ibuflen
kh        init      gih

          if (ksync==1) then
kLFOfreezerate =         1/kvalL
          elseif (ksync==0) then
kLFOfreezerate =         kfreezerate
          endif

kgate     lfo       1, kLFOfreezerate, 3
iphasor   ftgen     0, 0, 65536, 7, 0, 65536, 1 ; Phasor pointer from Mccurdy

areadL    osciliktp kspeed/ibuflen, iphasor, kPhOffsetL
kreadL    downsamp  areadL
kreadL    =         kreadL * ibuflen

kfzL      samphold  kreadL, kgate

          if (ktrig == 1) then
kpointL   =         kfzL
          elseif (ktrig == 0) then
kpointL   =         kreadL
          endif

fbufL     pvsbufread kpointL - kdelayL, kh
fbpl      pvsbandp  fbufL, kminL, kminL+150, kmaxL, kmaxL-150
fscaleL   pvscale   fbpl, kscale
fblurL    pvsblur   fscaleL, kblurtime, 1
aresynL   pvsynth   fblurL

areadR    osciliktp kspeed/ibuflen, iphasor, kPhOffsetR
kreadR    downsamp  areadR
kreadR    =         kreadR * ibuflen

kfzR      samphold  kreadR, kgate

          if (ktrig == 1) then
kpointR   =         kfzR
          elseif (ktrig == 0) then
kpointR   =         kreadR
          endif

fbufR     pvsbufread kpointR - kdelayR, kh
fbpr      pvsbandp  fbufR, kminR, kminR+150, kmaxR, kmaxR-150
fscaleR   pvscale   fbpr, kscale
fblurR    pvsblur   fscaleR, kblurtime, 1
aresynR   pvsynth   fblurR

aFBL      dcblock2  aresynL * kfeedback
aFBR      dcblock2  aresynR * kfeedback

aFB       =         aFBL + aFBR

aresynL   dcblock2  aresynL
aresynR   dcblock2  aresynR

amixL     ntrpol    ain, aresynL, kmix
amixR     ntrpol    ain, aresynR, kmix

kgainb1   init      0      ; Set 1: Gain, 0 to 1
idelay1   =         0      ; Set 1: Offset, 0 to 10
idelay1   init      0
kranddelay1 randi     2.0, gkrandrate, 0.5, 0, idelay1
fband1    pvsbufread gkt*kranddelay1+(idelay1*1000), kh
fbpband1  pvsbandp  fband1, kmin1, kmin1+150, kmax1, kmax1-150
aband1    pvsynth   fbpband1

kgainb2   init      0      ; Set 2: Gain, 0 to 1
idelay2   =         0      ; Set 2: Offset, 0 to 10
idelay2   init      0
kranddelay2 randi     2.0, gkrandrate, 0.5, 0, idelay2
fband2    pvsbufread gkt*kranddelay2+(idelay2*1000), kh, i(kmin2), i(kmax2)
fbpband2  pvsbandp  fband2, kmin2, kmin2+150, kmax2, kmax2-150
aband2    pvsynth   fbpband2

kgainb3   init      0      ; Set 3: Gain, 0 to 1
idelay3   =         0      ; Set 3: Offset, 0 to 10
idelay3   init      0
kranddelay3 randi     2.0, gkrandrate, 0.5, 0, idelay3
fband3    pvsbufread gkt*kranddelay3+(idelay3*1000), kh
fbpband3  pvsbandp  fband3, kmin3, kmin3+150, kmax3, kmax3-150
aband3    pvsynth   fbpband3

aoutl     sum       aband1*kgainb1, aband2*kgainb2, aband3*kgainb3, amixL*kgain
aoutr     sum       aband1*kgainb1, aband2*kgainb2, aband3*kgainb3, amixR*kgain

aclipl    clip      aoutl, 0, 1
aclipr    clip      aoutr, 0, 1

          outs      aclipl, aclipr

          endin
</CsInstruments>
<CsScore>
; starts instrument 1 and runs it for a week
i 1 0 36
</CsScore>
</CsoundSynthesizer>
