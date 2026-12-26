<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-pvsfreeze.csd: Freeze the Spectrum
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; Author: Iain McCurdy (2013)
; http://iainmccurdy.org/csound.html

          opcode    pvsfreeze_module, a, akkkkik
ain, kfreeza, kfreezf, kmix, klev, iFFT, klock xin

f_anal    pvsanal   ain, iFFT, iFFT/4, iFFT, 1 ; ANALYSE AUDIO INPUT SIGNAL AND OUTPUT AN FSIG
f_freeze  pvsfreeze f_anal, kfreeza, kfreezf
f_lock    pvslock   f_freeze, klock
aout      pvsynth   f_lock
amix      ntrpol    ain, aout, kmix     ; CREATE DRY/WET MIX
          xout      amix*klev
          endop

          instr     1
kmix      init      1                   ; Mix: Mix, 0 to 1
klev      init      0.5                 ; Mix: Level, 0 to 1
kfreeza   init      0                   ; Freeze: Amplitude
kfreezf   init      0                   ; Freeze: Amplitude 2
kfreezb   init      0                   ; Freeze: Both
klock     init      0                   ; Freeze: Lock phases

; triggering of 'Freeze All' mode
kon       =         1
koff      =         0
ktrigon   trigger   kfreezb, 0.5, 0
ktrigoff  trigger   kfreezb, 0.5, 1
          if(ktrigon==1) then

          elseif(ktrigoff==1) then

          endif

; audio input
ainL      diskin2   "fox.wav", 1, 0, 1  ; the live input
ainR      =         ainL

; auto freeze triggering
kauto     init      0                   ; Auto: On
kthresh   init      0.1                 ; Auto: Threshold, 0.001 to 0.5
kdelay    init      0.1                 ; Auto: Delay, 0.0001 to 0.5
          if kauto==1 then              ; if 'Auto' is on
krms      rms       ainL+ainR           ; scan RMS of audio signal
ktrig     trigger   krms, kthresh, 0    ; if signal crosses threshold upwards
ktrigdel  vdel_k    ktrig, kdelay, 0.5  ; delayed version of the trigger
          if ktrig==1 then              ; if initial threshold crossing occurs...

          endif
          if ktrigdel==1 then           ; if delayed trigger is received...

          endif
          endif

kofftrig  trigger   kauto, 0.5, 1       ; when 'Auto' is turned off generate a trigger
          if kofftrig==1 then           ; if 'Auto' is turned off...

          endif

; SET FFT ATTRIBUTES
kFFT      init      4                   ; Mix: FFT size, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

          if changed:k(kFFT)==1 then
          reinit    update
          endif
update:

aoutL     pvsfreeze_module ainL, kfreeza, kfreezf, kmix, klev, 2^(i(kFFT)+6), klock
aoutR     pvsfreeze_module ainR, kfreeza, kfreezf, kmix, klev, 2^(i(kFFT)+6), klock
          outs      aoutL, aoutR
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
