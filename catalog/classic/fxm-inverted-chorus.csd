<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-inverted-chorus.csd: Stereo from Mono: Chorus Upside Down
; Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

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

          instr     1                   ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1  ; the live input
; gainput diskin2 "file.wav", 1
gkflutter_type init      0              ; flutter_type, 0 to 2: Jitter | Sine | Triangle
gkflutter_freq init      0.694          ; flutter_freq, 0.1 to 10
gkflutter_amt init      0.007           ; flutter_amt, 0 to 0.05
gkdelay_adt init      3.852             ; delay_adt, 0.1 to 15
gkwidth_adt init      0.77              ; width_adt, 0 to 1
gkon_adt  init      1                   ; on_adt, 0 to 1
gklevel_adt init      1                 ; level_adt, 0 to 1
          endin

          instr     17                  ; Phase inverted chorus
          if gkon_adt == 1 then
aflutter  modulate  gainput, gkflutter_freq, gkflutter_amt, gkflutter_type, gkdelay_adt, 100

aout1     =         (gainput + (aflutter*gkwidth_adt) )*gklevel_adt
aout2     =         (gainput - (aflutter*gkwidth_adt) )*gklevel_adt
          else
aout1     =         gainput*gklevel_adt
aout2     =         gainput*gklevel_adt
          endif
          outs      aout1*.36, aout2*.36
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 4096 7 0 1024 1 2048 -1 1024 0

i 1  0 30
i 17 0 30
</CsScore>
</CsoundSynthesizer>
