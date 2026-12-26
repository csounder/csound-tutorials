<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-pvshift.csd: Frequency Shift in the Spectrum
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

; Iain McCurdy
; http://iainmccurdy.org/csound.html
; Frequency shifting effect using pvshift opcode.

          opcode    pvshift_module, a, akkkkki
ain, kshift, klowest, kfeedback, kmix, klev, iFFT xin
f_FB      pvsinit   iFFT, iFFT/4, iFFT, 1, 0  ; INITIALISE FEEDBACK FSIG
f_anal    pvsanal   ain, iFFT, iFFT/4, iFFT, 1 ; ANALYSE AUDIO INPUT SIGNAL AND OUTPUT AN FSIG
f_mix     pvsmix    f_anal, f_FB              ; MIX AUDIO INPUT WITH FEEDBACK SIGNAL
f_shift   pvshift   f_mix, kshift, klowest    ; SHIFT FREQUENCIES
f_FB      pvsgain   f_shift, kfeedback        ; CREATE FEEDBACK F-SIGNAL FOR NEXT PASS
aout      pvsynth   f_shift                   ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
amix      ntrpol    ain, aout, kmix           ; CREATE DRY/WET MIX
          xout      amix*klev
          endop

          instr     1
ainL      diskin2   "fox.wav", 1, 0, 1        ; the live input
ainR      =         ainL

; FOR TESTING
; gicos    ftgen    0,0,131072,11,1            ; test tone
; ainL    gbuzz    0.1,330,80,1,0.7,gicos    ; test tone
; ainR    =        ainL
; ainL,ainR    diskin2    "SynthPad.wav",1,0,1

kcoarse   init      0                         ; Coarse, -4000 to 4000
kfine     init      1                         ; Multiplier, -1 to 1
kporttime linseg    0, 0.001, 0.2
kshift    lineto    kcoarse*kfine, kporttime  ; ultimate freq. shift is sum of coarse and fine controls
klowest   init      20                        ; Lowest, 20 to 20000
kFB       init      0                         ; Feedback, 0 to 1
kmix      init      1                         ; Mix, 0 to 1
klev      init      0.5                       ; Level, 0 to 1

; SET FFT ATTRIBUTES
kFFT      init      4                         ; FFT, 1 to 7: 128 | 256 | 512 | 1024 | 2048 | 4096 | 8192

          if changed:k(kFFT)==1 then
          reinit    update
          endif
update:
aoutL     pvshift_module ainL, kshift, klowest, kFB, kmix, klev, 2^(i(kFFT)+6)
aoutR     pvshift_module ainR, kshift, klowest, kFB, kmix, klev, 2^(i(kFFT)+6)
          rireturn
          outs      aoutL, aoutR
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
