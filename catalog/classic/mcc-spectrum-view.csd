<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-spectrum-view.csd: Filters Under the Microscope
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicos     ftgen     0, 0, 131072, 11, 1
giFFTSizes[] fillarray 512, 1024, 2048, 4096, 8192

          instr     1
kFFTIndex init      2     ; FFT size, 1 to 5: 512 | 1024 | 2048 | 4096 | 8192
kFFTSize  =         giFFTSizes[kFFTIndex-1]
kFFTSize  init      1024
kporttime linseg    0, 0.01, 0.05
kcf       =         1000  ; Frequency, 1 to 20000
kcf       portk     kcf, kporttime
kres      init      0.5   ; Res./f back, -0.99 to 0.99
kord      init      8     ; Ordinates, 1 to 80
kQ        init      1     ; Q, 0.1 to 10
ksep      init      1     ; Separation, -3 to 3
kMode1    init      1     ; Mode 1
kMode2    init      0     ; Mode 2
kMode     =         kMode1 + (kMode2*2)
kMode     init      1
kBypass   init      1     ; Bypass
kLPF      init      0     ; Lowpass
kHPF      init      0     ; Highpass
kBPF      init      0     ; Bandpass
kBRF      init      0     ; Bandreject
kLPFRes   init      0     ; Lowpass resonance
kPhaser   init      0     ; Phaser
kComb     init      0     ; Comb
kLive     init      1     ; Live
kWhite    init      0     ; White noise
kPink     init      0     ; Pink noise
kSawtooth init      0     ; Sawtooth
kSquare   init      0     ; Square
kPulse    init      0     ; Pulse
kBuzz     init      0     ; Buzz
kOscillatorFreq =         300 ; Oscillator frequency, 1 to 11025
kNH       init      40    ; Number of harmonics, 1 to 80
kLH       init      1     ; Lowest harmonic, 1 to 20
kMul      init      1     ; Power mult, 0 to 2
kPW       init      0.005 ; Pulse width, 0.005 to 0.995
kOscillatorFreq portk     kOscillatorFreq, kporttime

kSmooth   init      0.5   ; Smooth, 0 to 5
kAudioGain =         0.1  ; Audio gain, 0 to 5
kAudioGain portk     kAudioGain, kporttime

          if kLive==1 then
aSig      diskin2   "fox.wav", 1, 0, 1 ; the live input
          elseif kWhite==1 then
aSig      noise     1, 0
          elseif kPink==1 then
aSig      pinkish   1
          elseif kSawtooth==1 then
aSig      vco2      0.4, kOscillatorFreq
          elseif kSquare==1 then
aSig      vco2      0.4, kOscillatorFreq, 2, 0.5
          elseif kPulse==1 then
aSig      vco2      3, kOscillatorFreq, 2, kPW
          elseif kBuzz==1 then
aSig      gbuzz     3, kOscillatorFreq, kNH, kLH, kMul, gicos
          endif

; Hide osc. freq control of not an oscillator
          if changed(kLive,kWhite,kPink)==1 then
          if kLive+kWhite+kPink == 0 then
          chnset    "visible(1)", "OscFreqID"
          else
          chnset    "visible(0)", "OscFreqID"
          endif
          endif

; Hide buzz controls if not buzz
          if changed(kBuzz)==1 then
          if kBuzz == 1 then
          chnset    "visible(1)", "Buzz1ID"
          chnset    "visible(1)", "Buzz2ID"
          chnset    "visible(1)", "Buzz3ID"
          else
          chnset    "visible(0)", "Buzz1ID"
          chnset    "visible(0)", "Buzz2ID"
          chnset    "visible(0)", "Buzz3ID"
          endif
          endif

; Hide buzz controls if not buzz
          if changed(kPulse)==1 then
          if kPulse == 1 then
          chnset    "visible(1)", "PWID"
          else
          chnset    "visible(0)", "PWID"
          endif
          endif

acf       interp    kcf
          if changed(kLPF,kHPF,kBPF,kBRF,kLPFRes,kPhaser,kComb)==1 then
          reinit    REINIT_FILTER
          endif
REINIT_FILTER:
          if i(kLPF)==1 then
aSig      butlp     aSig, acf
aSig      butlp     aSig, acf
aSig      butlp     aSig, acf
aSig      butlp     aSig, acf
          elseif i(kHPF)==1 then
aSig      buthp     aSig, acf
aSig      buthp     aSig, acf
aSig      buthp     aSig, acf
aSig      buthp     aSig, acf
          elseif i(kBPF)==1 then
aSig      butbp     aSig, acf, kcf*abs(1-kres)
          elseif i(kBRF)==1 then
aSig      butbr     aSig, acf, kcf*abs(1-kres)
          elseif i(kLPFRes)==1 then
aSig      moogladder aSig, kcf, abs(kres)
          elseif i(kPhaser)==1 then
          if changed(kord,kMode)==1 then
          reinit    UPDATE
          endif
UPDATE:
aSig      phaser2   aSig, kcf, kQ, kord, kMode, ksep, kres
          rireturn
          elseif i(kComb)==1 then
aSig      streson   aSig, kcf, kres
; a_ delayr 1
; aSig2 deltap3 a(1/kcf)
; delayw aSig+aSig2*kres
; aSig +=  aSig2
          endif

          if changed(kFFTSize)==1 then
          reinit    RESTART_FFT
          endif
RESTART_FFT:
iTabSize  =         i(kFFTSize)

iampFFT   ftgen     1, 0, iTabSize, 2, 0

; FFT ATTRIBUTES
ifftsize  =         iTabSize*2
ioverlap  =         ifftsize/4
iwinsize  =         ifftsize
iwintype  =         1

kgain     init      6     ; Y zoom, 0 to 99

fSig      pvsanal   aSig*kgain*2, ifftsize, ioverlap, iwinsize, iwintype
fSig2     pvsblur   fSig, kSmooth, 5

          if metro(16)==1 then
kflag     pvsftw    fSig2, iampFFT
          endif
          if kflag==1 then
          chnset    "tablenumber(1)", "ampFFT"
          endif

aAudioGain interp    kAudioGain
          outs      (aSig*aAudioGain)*8.5, (aSig*aAudioGain)*8.5

          if changed(kPhaser)==1 then
          if kPhaser==1 then
          chnset    "visible(1)", "Phs1ID"
          chnset    "visible(1)", "Phs2ID"
          chnset    "visible(1)", "Phs3ID"
          chnset    "visible(1)", "Phs4ID"
          chnset    "visible(1)", "Phs5ID"
          else
          chnset    "visible(0)", "Phs1ID"
          chnset    "visible(0)", "Phs2ID"
          chnset    "visible(0)", "Phs3ID"
          chnset    "visible(0)", "Phs4ID"
          chnset    "visible(0)", "Phs5ID"
          endif
          endif

          if changed(kLPF,kHPF,kBypass)==1 then
          if kLPF==1||kHPF==1||kBypass==1 then
          chnset    "visible(0)", "ResID"
          else
          chnset    "visible(1)", "ResID"
          endif
          endif

          if changed(kBypass)==1 then
          if kBypass==1 then
          chnset    "visible(0)", "CFID"
          else
          chnset    "visible(1)", "CFID"
          endif
          endif

kMOUSE_X  chnget    "MOUSE_X"
kMOUSE_Y  chnget    "MOUSE_Y"
          if changed(kMOUSE_X,kMOUSE_Y)==1 then
          if kMOUSE_X>1 && kMOUSE_X<609 && kMOUSE_Y>1 && kMOUSE_Y<299 then
kMOUSEFreq =         (kMOUSE_X/610) * (11025 * (1024/kFFTSize))
Spos      sprintfk  "pos(%d, %d), text(%d Hz), visible(1)", limit:k(kMOUSE_X, 0, 553), kMOUSE_Y-10, kMOUSEFreq
          chnset    Spos, "MOUSEFreqID"
          else
          chnset    "visible(0)", "MOUSEFreqID"
          endif
          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>
