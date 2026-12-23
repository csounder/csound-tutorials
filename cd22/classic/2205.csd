<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2205.csd: Filtering with Balance
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     5                 ; FILTERS A SOUNDFILE AND BALANCES THE OUTPUT
; INITIALIZATION BLOCK
idur      =         p3                ; DURATION
iampf     =         p4                ; SCALING AMPLITUDE FACTOR
iatt      =         p5                ; OVERALL ATTACK
idec      =         p6                ; OVERALL DECAY
Sfile   =         p7                ; SOUNDFILE CODE
isfskip   =         p8                ; SOUNDFILE SKIP
ipeamp    =         1.0               ; PULSATION FREQUENCY AMPLITUDE
ipfmin    =         p9                ; MINIMUM PULSATION FREQUENCY
ipffluc   =         p10-p9            ; PULSATION FREQUENCY FLUCTUATION
ipffunc   =         p11               ; PULSATION FREQUENCY FLUCTUATION FUNCTION
ipefunc   =         p12               ; PULSATION ENVELOPE FUNCTION
icfmin    =         p13               ; FILTER MINIMUM CENTER FREQUENCY
icffluc   =         p14-p13           ; FILTER CENTER FREQUENCY FLUCTUATION
icffunc   =         p15               ; FILTER CENTER FREQUENCY FUNCTION
ibwmin    =         p16               ; FILTER MINIMUM BANDWIDTH
ibwfluc   =         p17-p16           ; FILTER BANDWIDTH FLUCTUATION
ibwfunc   =         p18               ; FILTER BANDWIDTH FUNCTION
iampbal   =         1                 ; FILTER POWER BALANCING
; PULSATION
kpfreq    oscil1    0,ipffluc,idur,ipffunc ; FREQUENCY VARIATION
kpfreq    =         ipfmin+kpfreq
kpenv     oscil     ipeamp,kpfreq,ipefunc ; ENVELOPE
; OVERALL ENVELOPE
kenv      linen     iampf,iatt,idur,idec
kenv      =         kenv*kpenv        ; MULTIPLY BY PULSATION ENVELOPE
; FILTER PARAMETERS
kcf       oscil1    0,icffluc,idur,icffunc ; CENTER FREQUENCY
kcf       =         icfmin+kcf
kbw       oscil1    0,ibwfluc,idur,ibwfunc ; BANDWIDTH
kbw       =         (ibwmin+kbw)*kcf/100.0
; PROCESS
ain       diskin2   Sfile, 1, isfskip   ; INPUT SOUNDFILE
afilt     reson     ain,kcf,kbw,iampbal ; FILTER
aout      balance2  afilt,ain         ; BALANCE
          outall    kenv*aout
          endin
</CsInstruments>
<CsScore>
f5   0  4096  7 1 4096 0                            ; fluctuation of the pulsation frequency
f6   0  4096  19 1 1 270 1                          ; pulsation envelope
f7   0  4096  7 0 1024 1 1024 0.3 1024 0.8 1024 0.4 ; fluctuation of the center frequency
f8   0  4096  7 1 1024 0 1024 0.3 1024 0.4 1024 0   ; fluctuation of the bandwidth

; ins  strt  dur    amp  att   dec   file        skip  pmin  pmax  pffn  pefn  cmin  cmax  cfn  bmin  bmax  bfn
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     5     5.3   5     6     200   202   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     5.2   5.5   5     6     250   251   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     5.4   5.7   5     6     190   192   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     5.6   5.9   5     6     750   754   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     5.8   6.1   5     6     350   353   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     6     6.4   5     6     900   906   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     6.2   6.7   5     6     450   455   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     6.4   7     5     6     144   146   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     6.8   7.2   5     6     305   307   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     7     7.4   5     6     310   312   7    .1    .3    8
i 5    0     8.547  .4   .001  .005  "mono.aif"  0     7.2   7.6   5     6     190   192   7    .1    .3    8
</CsScore>
</CsoundSynthesizer>
