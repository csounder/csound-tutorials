<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-septieme-blues.csd: Septième Blues
; Anthony M. Kozar Jr.. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Septieme-blues.orc

; Anthony Kozar
; July 2006

; On the web at <http://anthonykozar.net/>
; Email

; Requires pans opcode plugin to render
; (available with Csound 5.04 or later for MacOS 9)

; Intruments 1 & 98 by Anthony Kozar.
; Instrument 99 is the work of another Csounder (see below for source).

; I am placing the portions of this Csound orchestra file
; that are my original work into the public domain.  I
; therefore waive all copyright interest in those portions.

; ; draft values
; ; kr      = 4410
; ; ksmps = 10

; ; final values

ga1       init      0
ga2       init      0

          opcode    pans, aa, akioo

asig, kx, ifn, imode, ioffset xin

ky        init      1                      ; this should be size of ifn table if imode = 0
aleft, aright, a3, a4 pan       asig, kx, ky, ifn, imode, ioffset

          xout      aleft, aright

          endop

; simple table-lookup oscillator instrument with 2nd oscillator for envelope
; the 2nd oscillator will be played for exactly one period
; also has constant pan position and reverb sends
          instr     1

idur      =         p3
iamp      =         p4
ifreq     =         p5
ipan      =         p6
irvrb     =         p7
ifnum     =         p8
ienvnum   =         p9
ipannum   =         p10

aenv      poscil    iamp, 1/idur, ienvnum  ; envelope oscillator
asig      poscil    aenv, ifreq, ifnum, rnd(1)
al, ar    pans      asig, ipan, ipannum, 1

ga1       =         ga1 + al*irvrb
ga2       =         ga2 + ar*irvrb

          outs      al/9930, ar/9930

          endin

; Sean Costello FDN reverb
; (opcode implementation by Istvan Varga)
          instr     98
irevfactor =         p4
ilowpass  =         p5
ioutputscale =         p6

          denorm    ga1, ga2
alr, arr  reverbsc  ga1, ga2, irevfactor, ilowpass, sr, 0.2

          outs      (alr*ioutputscale)/9930, (arr*ioutputscale)/9930
ga1       =         0
ga2       =         0
          endin

; ; Stanford Reverb
; ; Available from the Csound FTP site at Bath Univ.
; ; ftp://earth.cs.bath.ac.uk/pub/dream/documentation/orchestras+scores/reverbs/stanford
; instr 99
; irevfactor    =   p4
; ilowpass      =   9000
; ioutputscale  =   p5
; idel1  = 1237.000/sr
; idel2  = 1381.000/sr
; idel3  = 1607.000/sr
; idel4  = 1777.000/sr
; idel5  = 1949.000/sr
; idel6  = 2063.000/sr
; idel7  = 307.000/sr
; idel8  = 97.000/sr
; idel9  = 71.000/sr
; idel10 = 53.000/sr
; idel11 = 47.000/sr
; idel12 = 37.000/sr
; idel13 = 31.000/sr
; icsc1 = .822 * irevfactor
; icsc2 = .802 * irevfactor
; icsc3 = .773 * irevfactor
; icsc4 = .753 * irevfactor
; icsc5 = .753 * irevfactor
; icsc6 = .753 * irevfactor
; icsc7 = .7 * irevfactor
; acomb1  comb    ga1, icsc1, idel1
; acomb2  comb    ga1, icsc2, idel2
; acomb3  comb    ga1, icsc3, idel3
; acomb4  comb    ga1, icsc4, idel4
; acomb5  comb    ga1, icsc5, idel5
; acomb6  comb    ga1, icsc6, idel6
; acomball = acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6
; allp1   alpass  acomball, icsc7, idel7
; allp2   alpass  allp1, icsc7, idel8
; allp3   alpass  allp2, icsc7, idel9
; alow    tone    allp3, ilowpass
; allp4   alpass  alow, icsc7, idel10
; allp5   alpass  allp4, icsc7, idel12
; arevout1  =  allp5 * ioutputscale
; acomb1  comb    ga2, icsc1, idel1
; acomb2  comb    ga2, icsc2, idel2
; acomb3  comb    ga2, icsc3, idel3
; acomb4  comb    ga2, icsc4, idel4
; acomb5  comb    ga2, icsc5, idel5
; acomb6  comb    ga2, icsc6, idel6
; acomball = acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6
; allp1   alpass  acomball, icsc7, idel7
; allp2   alpass  allp1, icsc7, idel8
; allp3   alpass  allp2, icsc7, idel9
; alow    tone    allp3, ilowpass
; allp4   alpass  alow, icsc7, idel10
; allp6   alpass  allp4,icsc7, idel13
; arevout2   =  allp6 * ioutputscale
; outs arevout1, arevout2
; ga1 = 0
; ga2 = 0
; endin
</CsInstruments>
<CsScore>
; Common Music output of 18-Jul-2006 20:41:57

; Septieme blues
; by Anthony M. Kozar Jr.
; July 2006
; Copyright (C) 2006, all rights reserved.

; On the web at <http://anthonykozar.net/>
; Email

; The author grants to you a license to use
; this Csound score file under the terms of the
; Creative Commons Attribution-ShareAlike License.
; If you do not accept the terms of this license,
; then you are not permitted to copy, distribute,
; perform, broadcast, or make derivative works of
; this work. Contact me if you want to license
; this work under different terms.

; To view a copy of the CC license, visit
; http://creativecommons.org/licenses/by-sa/2.0/
; or send a letter to
; Creative Commons
; 559 Nathan Abbott Way
; Stanford, California 94305, USA.

; Render with orchestra file 'Septieme-blues.orc'
f 1 0 65536 10 1 .5 .8 .4 .2 .45 .9 .4 .1 .025 .01 .005  ; Septieme blues waveform
f 2 0 65536 -19 1 .5 270 .5  ; inverted cosine envelope
f 3 0 8193 -19 .25 1 0 0  ; 1st quadrant sine for pans

i 1  0.000  5.000 3612.263 72.000  0.500 0.700 1 2 3
i 98 0.000  36    0.850    14000   0.500
i 1  3.171  4.670 4617.190 108.000 0.450 0.700 1 2 3
i 1  7.007  4.330 4655.232 126.000 0.400 0.700 1 2 3
i 1  10.134 5.000 4453.018 72.000  0.500 0.700 1 2 3
i 1  14.283 4.000 5821.077 168.000 0.300 0.700 1 2 3
i 1  15.703 4.670 3927.254 108.000 0.450 0.700 1 2 3
i 1  17.992 3.670 4450.322 216.000 0.200 0.700 1 2 3
i 1  20.268 5.000 5054.176 72.000  0.500 0.700 1 2 3
i 1  21.784 4.330 5471.019 126.000 0.400 0.700 1 2 3
i 1  23.344 2.000 1893.977 576.000 0.910 0.700 1 2 3
i 1  25.893 2.000 3917.168 504.000 0.850 0.700 1 2 3
i 1  26.022 3.670 4196.316 216.000 0.200 0.700 1 2 3
i 1  28.062 1.500 3214.306 432.000 0.790 0.700 1 2 3
i 1  28.235 4.670 3760.199 108.000 0.450 0.700 1 2 3
i 1  28.528 7.500 3550.419 48.000  0.000 0.700 1 2 3
i 1  30.039 4.000 4642.952 168.000 0.300 0.700 1 2 3
i 1  30.402 5.000 5469.452 72.000  0.500 0.700 1 2 3
i 1  31.263 1.500 3029.042 403.200 0.730 0.700 1 2 3
i 1  32.554 1.500 4062.681 384.000 0.670 0.700 1 2 3
i 1  32.582 2.000 3210.794 576.000 0.910 0.700 1 2 3
i 1  34.052 3.670 5889.218 216.000 0.200 0.700 1 2 3
i 1  36.561 4.330 3368.497 126.000 0.400 0.700 1 2 3
i 1  37.196 3.000 2716.919 336.000 0.610 0.700 1 2 3
i 1  39.546 1.500 3000.773 432.000 0.790 0.700 1 2 3
i 1  39.854 2.000 3310.265 504.000 0.850 0.700 1 2 3
i 1  40.536 5.000 6126.948 72.000  0.500 0.700 1 2 3
i 1  40.767 4.670 3768.385 108.000 0.450 0.700 1 2 3
i 1  40.885 3.000 4989.398 288.000 0.550 0.700 1 2 3
i 1  41.820 2.000 2778.426 576.000 0.910 0.700 1 2 3
i 1  42.082 3.670 4604.404 216.000 0.200 0.700 1 2 3
i 1  45.795 4.000 5967.005 168.000 0.300 0.700 1 2 3
i 1  48.070 3.000 3840.161 288.000 0.550 0.700 1 2 3
i 1  48.555 1.500 2702.369 384.000 0.670 0.700 1 2 3
i 1  48.817 3.000 5050.293 336.000 0.610 0.700 1 2 3
i 1  50.112 3.670 4016.218 216.000 0.200 0.700 1 2 3
i 1  50.670 5.000 5563.855 72.000  0.500 0.700 1 2 3
i 1  51.030 1.500 2068.205 432.000 0.790 0.700 1 2 3
i 1  51.058 2.000 1846.580 576.000 0.910 0.700 1 2 3
i 1  51.338 4.330 6210.888 126.000 0.400 0.700 1 2 3
i 1  53.246 1.500 3586.329 403.200 0.730 0.700 1 2 3
i 1  53.299 4.670 5456.256 108.000 0.450 0.700 1 2 3
i 1  53.815 2.000 2309.410 504.000 0.850 0.700 1 2 3
i 1  55.255 3.000 3937.458 288.000 0.550 0.700 1 2 3
i 1  58.142 3.670 5976.630 216.000 0.200 0.700 1 2 3
i 1  59.279 7.500 4663.468 48.000  0.000 0.700 1 2 3
e
</CsScore>
</CsoundSynthesizer>
