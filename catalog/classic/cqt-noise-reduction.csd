<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-noise-reduction.csd: Noise Reduction by Learning
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          turnon    1
fsig2     pvsinit   1024, 256, 1024, 0
          instr     1999                ; the end
          event_i   "e", 0, 4
          endin

          instr     1
klearning init      0
ifftsize  =         1024
ioverlap  =         256
iwinsize  =         1024
iwintype  =         0

kratio    init      0                   ; ratio, 0 to 1
kgain     init      0.1                 ; gain, 0 to 0.1
klearn    init      0                   ; learn, 0 to 1
kbypass   init      0                   ; bypass

ain       diskin2   "fox.wav", 1, 0, 1  ; the live input

          if kbypass == 1 then
aout      =         ain
          else
fsig      pvsanal   ain, ifftsize, ioverlap, iwinsize, iwintype
ffilt     pvstencil fsig, kratio, kgain, 1
aout      pvsynth   ffilt
          endif

          outall    aout*.85

          if klearn == 1 then
krms      rms       ain
          if krms > 0.00000001 then
klearning =         klearning + 1
kflag     pvsftw    fsig, 2
          vaddv     1, 2, 1024
          endif
          elseif klearning > 0 then
          vmult     1, 1/klearning, 1024
klearning =         0
          endif

          endin

          instr     2                   ; clear mask table
gin       ftgen     1, 0, 1024, 2, 0
          turnoff
          endin

          instr     3                   ; mask white noise
gin       ftgen     1, 0, 1024, -7, 0.006, 1024, 0.006
          turnoff
          endin
</CsInstruments>
<CsScore>
i 1999 0 4  ; stops after 4 seconds
f 1 0 1024 -7 0.006 1024 0.006
f 2 0 1024 2 0  ; temp amp table

i 2 0 1
i 3 0 1
</CsScore>
</CsoundSynthesizer>
