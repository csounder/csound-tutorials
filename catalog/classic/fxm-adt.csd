<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-adt.csd: Artificial Double Tracking
; Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; % ADT - Artificial Double Tracking
; %
; % * Delay: the time the ADT signal is delayed, 10 - 50 ms. * Dra Level: the level of the original signal. * ADT Level: the level of the ADT signal. * ADT Pan: the pan position of the ADT signal, the original signal is positioned at the opposite side. * Wow: amount of low frequency playback speed variation, 0 - 0.2%. * WowFreq.: low frequency playback speed variation rate, 0 - 6Hz. * Waveform: waveform of Wow, Sine or Triangle. * Flutter: amount of high frequency playback speed variation, 0 - 0.2%. * FlutFreq.: high frequency playback speed variation rate, 4 - 60Hz. * Waveform: waveform of Flutter, Sine or Triangle.

          opcode    modulate, a, akkkki
ain, kfreq, kamp, ktype, kdelay, imaxtime xin
          if ktype == 0 then
amod      jspline   kamp, kfreq, kfreq
          elseif ktype == 1 then
amod      poscil    kamp, kfreq, 1
          elseif ktype == 2 then
amod      poscil    kamp, kfreq, 2
          endif

aout      vdelay3   ain, kdelay *(1.00001 + amod), imaxtime
          xout      aout
          endop

          instr     1          ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1 ; the live input
; gainput diskin2 "file.wav", 1
gkflutter_type init      0     ; Flutter type, 0 to 2: Jitter | Sine | Triangle
gkflutter_freq init      9.6   ; Flutter frequency, 4 to 60
gkflutter_amt init      0.008  ; Flutter amount, 0 to 0.2
gkwow_type init      2         ; Wow type, 0 to 2: Jitter | Sine | Triangle
gkwow_freq init      4.348     ; Wow frequency, 0.1 to 6
gkwow_amt init      0.008      ; Wow amount, 0 to 0.2
gkdelay_adt init      4.658    ; Enable, 0.1 to 10
gkon_adt  init      1          ; On adt, 0 to 1
gklevel_adt init      0.81     ; Level, 0 to 1
          endin

          instr     16         ; ADT method
          if gkon_adt == 1 then
aflutter  modulate  gainput, gkflutter_freq, gkflutter_amt, gkflutter_type, gkdelay_adt, 100
awow      modulate  aflutter, gkwow_freq, gkwow_amt, gkwow_type, gkdelay_adt, 100
aout1     =         gainput*gklevel_adt
aout2     =         awow*gklevel_adt
          else
aout1     =         gainput*gklevel_adt
aout2     =         gainput*gklevel_adt
          endif
          outs      aout1, aout2
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 7 0 1024 1 2048 -1 1024 0
i 1  0 30
i 16 0 30
</CsScore>
</CsoundSynthesizer>
