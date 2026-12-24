<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-shimmer.csd: Shimmer Reverb
; Steven Yi. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 36
          endin

          instr     ShimmerReverb
ain       =         diskin2:a("fox.wav", 1, 0, 1)
al        =         ain
ar        =         ain

; pre-delay
al        =         vdelay3(al, 100, 100)
ar        =         vdelay3(ar, 100, 100)

afbl      init      0
afbr      init      0
ifblvl    =         0.45

al        =         al + (afbl * ifblvl)
ar        =         ar + (afbr * ifblvl)

; important, or signal bias grows rapidly
al        =         dcblock2(al)
ar        =         dcblock2(ar)

al        =         tanh(al)
ar        =         tanh(ar)

al, ar    reverbsc  al, ar, 0.95, 16000

iratio    =         1.5
ideltime  =         100

ifftsize  =         2048
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1     ; von-Hann window

fftin     pvsanal   al, ifftsize, ioverlap, iwinsize, iwinshape
fftscale  pvscale   fftin, iratio, 0, 1
atransL   pvsynth   fftscale

fftin2    pvsanal   ar, ifftsize, ioverlap, iwinsize, iwinshape
fftscale2 pvscale   fftin2, iratio, 0, 1
atransR   pvsynth   fftscale2

; ; delay the feedback to let it build up over time
afbl      =         vdelay3(atransL, ideltime, ideltime)
afbr      =         vdelay3(atransR, ideltime, ideltime)

          outs      al*.74, ar*.74

          endin

          schedule("ShimmerReverb", 0, -1)
</CsInstruments>
<CsScore>
i 1999 0 36  ; stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
