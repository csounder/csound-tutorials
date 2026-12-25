<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-shimmer-live.csd: Shimmer Reverb
; Steven Yi. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    shimmer_reverb, aa, aakkkkkk
al, ar, kpredelay, krvbfblvl, krvbco, kfblvl, kfbdeltime, kratio xin

; pre-delay
al        =         vdelay3(al, kpredelay, 1000)
ar        =         vdelay3(ar, kpredelay, 1000)

afbl      init      0
afbr      init      0

al        =         al + (afbl * kfblvl)
ar        =         ar + (afbr * kfblvl)

; important, or signal bias grows rapidly
al        =         dcblock2(al)
ar        =         dcblock2(ar)

; tanh for limiting
al        =         tanh(al)
ar        =         tanh(ar)

al, ar    reverbsc  al, ar, krvbfblvl, krvbco

ifftsize  =         2048
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1     ; von-Hann window

fftin     pvsanal   al, ifftsize, ioverlap, iwinsize, iwinshape
fftscale  pvscale   fftin, kratio, 0, 1
atransL   pvsynth   fftscale

fftin2    pvsanal   ar, ifftsize, ioverlap, iwinsize, iwinshape
fftscale2 pvscale   fftin2, kratio, 0, 1
atransR   pvsynth   fftscale2

; ; delay the feedback to let it build up over time
afbl      =         vdelay3(atransL, kfbdeltime, 4000)
afbr      =         vdelay3(atransR, kfbdeltime, 4000)

          xout      al, ar
          endop
          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     ShimmerReverb
ain       =         diskin2:a("fox.wav", 1, 0, 1)
al        =         ain
ar        =         ain

al, ar    shimmer_reverb al, ar, 100, .95, 16000, 0.45, 100, 1.5

          outs      al*.73, ar*.73

          endin

          schedule("ShimmerReverb", 0, -1)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
