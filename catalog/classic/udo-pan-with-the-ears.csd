<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-pan-with-the-ears.csd: Panning by Time and Colour
; Hans Mikelson and Steven Yi. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    pan_delay_and_filtered, aa, akki
asig, kpan, kfco, iq xin
aflt      moogvcf   asig, kfco, iq

kangle    =         kpan * 3.14159265359 * .5  ; Compute pan*pi/2
kpanl     =         sin(kangle)                ; Left pan value
kpanr     =         cos(kangle)                ; Right pan value
kpl       =         kpanl*.5+.5                ; Generate a value between .5 and 1
kpr       =         kpanr*.5+.5                ; Generate a value between .5 and 1
adell     vdelay3   aflt, kpanr*.7+.05, 2      ; Delay left side .05 to .7 msec
adelr     vdelay3   aflt, kpanl*.7+.05, 2      ; Delay right side .05 to .7 msec
afltl     butterlp  adell, 4000+kpanl*10000    ; Generate a low pass filtered signal
afltr     butterlp  adelr, 4000+kpanr*10000    ; Same for the right side
aoutl     =         adell*kpan+afltl*(1-kpan)  ; Crossfade between delayed and filtered signal
aoutr     =         adelr*(1-kpan)+afltr*kpan  ; Same for the right side
          xout      aoutl*kpl, aoutr*kpr       ; Declick and output
          endop

          instr     1
kSpeed    init      0.2                        ; Turns in a second, 0 to 2
kPlace    init      0.5                        ; Place, 0 to 1
kWidth    init      0.5                        ; Width of the movement, 0 to 0.5
kCutoff   init      9000                       ; Brightness, 500 to 12000
ain       diskin2   "fox.wav", 1, 0, 1         ; the live input
kmove     poscil    kWidth, kSpeed
kpan      limit     kPlace+kmove, 0, 1
aL, aR    pan_delay_and_filtered ain, kpan, kCutoff, .1
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
