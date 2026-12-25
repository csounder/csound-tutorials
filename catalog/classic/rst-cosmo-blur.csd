<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-blur.csd: COSMO: Spectral Blur
; Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Spectral Blur - 1 in / 1 out

          opcode    Blur, a, akkk

ain, kBlurTime, kGain, kDryWet xin

kBlurTime expcurve  kBlurTime, 10
kBlurTime scale     kBlurTime, 3, 0.1
kGain     scale     kGain, 5, 1
kDryWet   scale     kDryWet, 1, 0

          if 0 == 1 then
Stime     sprintfk  "Blur Time: %fs", kBlurTime

Sgain     sprintfk  "Blur Gain: %f", kGain

Smix      sprintfk  "Blur Mix: %f", kDryWet
          endif

ifftsize  =         4096
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window

fftin     pvsanal   ain, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of the audio-signal
fftblur   pvsblur   fftin, kBlurTime, 3                         ; blur
aBlur     pvsynth   fftblur                                     ; resynthesis

aOut      ntrpol    ain, aBlur * kGain, kDryWet

          xout      aOut

          endop

; Spectral Blur - 1 in / 2 out

          opcode    Blur, aa, akkk

ain, kBlurTime, kGain, kDryWet xin

aOutL     Blur      ain, kBlurTime, kGain, kDryWet
aOutR     Blur      ain, kBlurTime, kGain, kDryWet

          xout      aOutL, aOutR

          endop

; Spectral Blur - 2 in / 2 out

          opcode    Blur, aa, aakkkk

ainL, ainR, kBlurTime, kGain, kDryWet, kStereoMode xin

kStereoMode =         kStereoMode > 0.5 ? 1 : 0
          if 0 == 1 then
Sstereo   sprintfk  "Blur Stereo on/off: %d", kStereoMode
          endif

          if kStereoMode == 1 then
aOutL     Blur      ainL, kBlurTime, kGain, kDryWet
aOutR     Blur      ainR, kBlurTime, kGain, kDryWet
          else
ainMono   =         (ainL + ainR) * 0.5
aOutL     Blur      ainMono, kBlurTime, kGain, kDryWet
aOutR     Blur      ainMono, kBlurTime, kGain, kDryWet
          endif

          xout      aOutL, aOutR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1                          ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                                         ; Mix, 0 to 1

; Use analog input 1 to control Time
kTime     init      0.5                                         ; Time, 0 to 1

; Use analog input 2 to control Gain
kGain     init      0.8                                         ; Gain, 0 to 1

; All arguments are normalized (0-1)

; Blur Arguments: Blur time, Gain, Dry/wet mix[, StereoMode]
; Blur Defaults:  0.2, 0, 0.8, 1
aL, aR    Blur      aL, aR, kTime, kGain, kMix, 1

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
