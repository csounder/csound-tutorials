<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2207.csd: Cross-Fade of Balanced and Scaled Output
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     7                 ; PROCESSES A STEREO SOUNDFILE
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
ixfunc    =         p19               ; CROSSFADE FUNCTION, BALANCED AND SCALED OUTPUT
inenv     =         1                 ; NORMALIZES ENVELOPE
; PULSATION
kpfreq    oscil1    0,ipffluc,idur,ipffunc ; FREQUENCY VARIATION
kpfreq    =         ipfmin+kpfreq
kpenv     oscil     ipeamp,kpfreq,ipefunc ; ENVELOPE
; OVERALL ENVELOPE
kenv      linen     inenv,iatt,idur,idec
kenv      =         kenv*kpenv        ; MULTIPLY BY PULSATION ENVELOPE
; FILTER PARAMETERS
kcf       oscil1    0,icffluc,idur,icffunc ; CENTER FREQUENCY
kcf       =         icfmin+kcf
kbw       oscil1    0,ibwfluc,idur,ibwfunc ; BANDWIDTH
kbw       =         (ibwmin+kbw)*kcf/100.0
; PROCESS
al,ar     diskin2   Sfile, 1, isfskip   ; INPUT SOUNDFILE
afiltl    reson     al,kcf,kbw,iampbal ; FILTER LEFT CHANNEL
afiltr    reson     ar,kcf,kbw,iampbal ; FILTER RIGHT CHANNEL
aball     balance2  afiltl,al         ; BALANCE LEFT CHANNEL
abalr     balance2  afiltr,ar         ; BALANCE RIGHT CHANNEL
kxf       oscil1    0,inenv,idur,ixfunc ; CROSSFADE FUNCTION
aoutl     =         kxf*aball+(1-kxf)*afiltl*iampf
aoutr     =         kxf*abalr+(1-kxf)*afiltr*iampf
          outch     1, kenv*aoutl, 2, kenv*aoutr ; OVERALL ENVELOPE AND OUTPUT
          endin
</CsInstruments>
<CsScore>
f5   0  4096  5 0.01 2624 0.4 128 1 96 0.3 1248 0.001         ; fluctuation of the pulsation frequency
f6   0  4096  19 1 1 270 1                                    ; pulsation envelope
f7   0  4096  5 0.001 2752 1 1344 0.6                         ; fluctuation of the center frequency
f8   0  4096  7 1 2048 0 248 1                                ; fluctuation of the bandwidth
f9   0  4096  9 3.1 0.9 0 5.43 0.7 24 7.57 0.2 106 9.9 0.1 90 ; cross-fade

; ins  strt  dur     amp  att  dec  file          skip  pmin   pmax  pffn  pefn  cmin  cmax  cfn  bmin    bmax    bfn  xfade
i 7    0     23.232  2    .1   .1   "stereo.aif"  0     0.1    1     5     6     100   105   7    .05     .15     8    9
i 7    0.1   23.232  2    .1   .1   "stereo.aif"  0     0.01   1.9   5     6     141   149   7    .0705   .047    8    9
i 7    0.2   23.232  2    .1   .1   "stereo.aif"  0     0.02   2.8   5     6     210   220   7    .0105   .66     8    9
i 7    0.3   23.232  2    .1   .1   "stereo.aif"  0     0.04   3.7   5     6     443   465   7    .02215  .1395   8    9
i 7    0.4   23.232  2    .1   .1   "stereo.aif"  0     0.08   4.6   5     6     564   580   7    .0282   .1740   8    9
i 7    0.5   23.232  2    .1   .1   "stereo.aif"  0     0.16   5.5   5     6     749   784   7    .03745  .2352   8    9
i 7    0.6   23.232  2    .1   .1   "stereo.aif"  0     0.32   6.4   5     6     1045  1099  7    .05225  .3297   8    9
i 7    0.7   23.232  2    .1   .1   "stereo.aif"  0     0.64   7.3   5     6     1558  1630  7    .0779   .489    8    9
i 7    0.8   23.232  2    .1   .1   "stereo.aif"  0     1.28   8.2   5     6     1849  1944  7    .09245  .5832   8    9
i 7    0.9   23.232  2    .1   .1   "stereo.aif"  0     2.56   9.1   5     6     2111  2216  7    .01055  .06648  8    9
i 7    1     23.232  2    .1   .1   "stereo.aif"  0     5.12   10    5     6     2483  2617  7    .01241  .07851  8    9
i 7    1.2   23.232  2    .1   .1   "stereo.aif"  0     10.24  9.6   5     6     2912  3050  7    .01456  .09150  8    9
i 7    1.4   23.232  2    .1   .1   "stereo.aif"  0     14     8.7   5     6     3444  3616  7    .01722  .10848  8    9
i 7    1.6   23.232  2    .1   .1   "stereo.aif"  0     18     7.8   5     6     3970  4168  7    .01985  .1191   8    9
i 7    1.8   23.232  2    .1   .1   "stereo.aif"  0     15     6.9   5     6     4525  4731  7    .02675  .13605  8    9
</CsScore>
</CsoundSynthesizer>
