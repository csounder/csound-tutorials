<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-sig-looper.csd: A Looper with a Crossfade
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    SigSample, a, akkii
          setksmps  1
ap        init      0
kp        init      0
kcnt      init      0
kfad      init      0
kini      init      0
; sig, pitch, trigger, ftable, dur, crossfd
ain, kpit, ktr, ifn, ic xin
icft      =         ic*sr               ; crossfade samples
ilen      =         ftlen(ifn)          ; end point
ap        =         kp
          if ktr >= 1 then              ; recording block
          if kini == 0 then
kp        =         0
kini      =         1
kcnt      =         0
kfad      =         1
          endif
          tablew    ain, ap, ifn, 0, 0, 1
kp        =         kp + 1
          if kp >= ilen then
kend      =         ilen
          else
kend      =         kp
          endif
          endif

          if ktr < 1 then
kini      =         0
          if kfad == 1 then             ; crossfade block
          if kcnt < icft then
kfd       =         kcnt/icft
as        table     ap-kend, ifn, 0, 0, 1
          tablew    ain*(1-kfd)+as*kfd, ap-kend, ifn, 0, 0, 1
kp        =         kp + 1
kcnt      =         kcnt + 1
          else
kfad      =         0
          endif

          endif

          if kfad == 0 then             ; playback only
aout      table     ap, ifn, 0, 0, 1
kp        =         kp + kpit
          if kp > kend then
kp        =         kp - kend
          elseif kp < 0 then
kp        =         kend - 1
          endif
          endif
          endif
          xout      aout
          endop

          instr     1
asig      diskin2   "fox.wav", 1, 0, 1  ; the live input
ktr       oscil     1, 1/15, 2
as        SigSample asig, 1, ktr, 1, 0.5
          outall    (as+asig)*.81
          endin
</CsInstruments>
<CsScore>
f 1 0 524288 7 0 524288 0  ; enough space for 11 secs
f 2 0 512 7 1 100 1 0 0 412 0
i 1 0 30
</CsScore>
</CsoundSynthesizer>
