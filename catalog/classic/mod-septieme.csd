<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-septieme.csd: Septième
; Anthony M. Kozar Jr.. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Septieme.orc

; Anthony Kozar
; October 2005

; On the web at <http://anthonykozar.net/>
; Email

; Requires pans opcode plugin to render
; (available with Csound 5.04 or later for MacOS 9)

; Intrument 1 by Anthony Kozar.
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

          outs      al/32768, ar/32768

          endin

; Stanford Reverb
; Available from the Csound FTP site at Bath Univ.
; ftp://earth.cs.bath.ac.uk/pub/dream/documentation/orchestras+scores/reverbs/stanford
          instr     99

irevfactor =         p4
ilowpass  =         9000
ioutputscale =         p5

idel1     =         1237.000/sr
idel2     =         1381.000/sr
idel3     =         1607.000/sr
idel4     =         1777.000/sr
idel5     =         1949.000/sr
idel6     =         2063.000/sr
idel7     =         307.000/sr
idel8     =         97.000/sr
idel9     =         71.000/sr
idel10    =         53.000/sr
idel11    =         47.000/sr
idel12    =         37.000/sr
idel13    =         31.000/sr

icsc1     =         .822 * irevfactor
icsc2     =         .802 * irevfactor
icsc3     =         .773 * irevfactor
icsc4     =         .753 * irevfactor
icsc5     =         .753 * irevfactor
icsc6     =         .753 * irevfactor

icsc7     =         .7 * irevfactor

acomb1    comb      ga1, icsc1, idel1
acomb2    comb      ga1, icsc2, idel2
acomb3    comb      ga1, icsc3, idel3
acomb4    comb      ga1, icsc4, idel4
acomb5    comb      ga1, icsc5, idel5
acomb6    comb      ga1, icsc6, idel6

acomball  =         acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6

allp1     alpass    acomball, icsc7, idel7
allp2     alpass    allp1, icsc7, idel8
allp3     alpass    allp2, icsc7, idel9
alow      tone      allp3, ilowpass
allp4     alpass    alow, icsc7, idel10
allp5     alpass    allp4, icsc7, idel12
arevout1  =         allp5 * ioutputscale

acomb1    comb      ga2, icsc1, idel1
acomb2    comb      ga2, icsc2, idel2
acomb3    comb      ga2, icsc3, idel3
acomb4    comb      ga2, icsc4, idel4
acomb5    comb      ga2, icsc5, idel5
acomb6    comb      ga2, icsc6, idel6

acomball  =         acomb1 + acomb2 + acomb3 + acomb4 + acomb5 + acomb6

allp1     alpass    acomball, icsc7, idel7
allp2     alpass    allp1, icsc7, idel8
allp3     alpass    allp2, icsc7, idel9
alow      tone      allp3, ilowpass
allp4     alpass    alow, icsc7, idel10
allp6     alpass    allp4, icsc7, idel13
arevout2  =         allp6 * ioutputscale

          outs      arevout1/32768, arevout2/32768

ga1       =         0
ga2       =         0

          endin
</CsInstruments>
<CsScore>
; Common Music output of 18-Jul-2006 14:54:17

; Septieme
; by Anthony M. Kozar Jr.
; October 2005 - July 2006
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

; Render with orchestra file 'Septieme.orc'
f 1 0 65536 10 1 .5 .1 .3 .5 .7 .9 .55 .2  ; the 'Septieme' waveform
f 2 0 65536 -19 1 .5 270 .5  ; inverted cosine envelope
f 3 0 8193 -19 .25 1 0 0  ; 1st quadrant sine for pans

i 1  0.000  5.000 4985.565 64.000  0.500 0.500 1 2 3
i 99 0.000  36    6.000    0.500
i 1  2.556  4.670 5059.135 96.000  0.550 0.500 1 2 3
i 1  4.007  4.330 4972.033 128.000 0.600 0.500 1 2 3
i 1  8.013  5.000 5617.112 64.000  0.500 0.500 1 2 3
i 1  8.930  4.670 5658.752 96.000  0.550 0.500 1 2 3
i 1  9.888  4.330 4953.492 128.000 0.600 0.500 1 2 3
i 1  12.539 4.000 4011.014 160.000 0.800 0.500 1 2 3
i 1  15.304 4.670 4497.317 96.000  0.550 0.500 1 2 3
i 1  15.769 4.330 4087.698 128.000 0.600 0.500 1 2 3
i 1  16.026 5.000 3709.940 64.000  0.500 0.500 1 2 3
i 1  21.650 4.330 4894.496 128.000 0.600 0.500 1 2 3
i 1  21.678 4.670 3352.792 96.000  0.550 0.500 1 2 3
i 1  21.777 3.670 3286.259 224.000 0.400 0.500 1 2 3
i 1  22.962 4.000 5503.223 160.000 0.800 0.500 1 2 3
i 1  23.344 3.330 4908.778 256.000 0.300 0.500 1 2 3
i 1  24.039 5.000 5815.859 64.000  0.500 0.500 1 2 3
i 1  27.531 4.330 4854.362 128.000 0.600 0.500 1 2 3
i 1  28.052 4.670 6224.975 96.000  0.550 0.500 1 2 3
i 1  28.528 3.000 4539.500 288.000 0.200 0.500 1 2 3
i 1  29.554 3.670 6098.843 224.000 0.400 0.500 1 2 3
i 1  32.052 5.000 3864.446 64.000  0.500 0.500 1 2 3
i 1  32.582 3.330 5822.914 256.000 0.300 0.500 1 2 3
i 1  33.385 4.000 3806.717 160.000 0.800 0.500 1 2 3
i 1  33.412 4.330 5733.040 128.000 0.600 0.500 1 2 3
i 1  34.426 4.670 4117.353 96.000  0.550 0.500 1 2 3
i 1  37.331 3.670 4541.239 224.000 0.400 0.500 1 2 3
i 1  39.293 4.330 5282.733 128.000 0.600 0.500 1 2 3
i 1  40.065 5.000 4592.886 64.000  0.500 0.500 1 2 3
i 1  40.800 4.670 4715.822 96.000  0.550 0.500 1 2 3
i 1  41.820 3.330 4080.472 256.000 0.300 0.500 1 2 3
i 1  42.489 3.000 3498.096 288.000 0.200 0.500 1 2 3
i 1  43.808 4.000 5058.365 160.000 0.800 0.500 1 2 3
i 1  45.108 3.670 5074.808 224.000 0.400 0.500 1 2 3
i 1  45.174 4.330 3560.688 128.000 0.600 0.500 1 2 3
i 1  47.174 4.670 6293.917 96.000  0.550 0.500 1 2 3
i 1  48.078 5.000 4813.092 64.000  0.500 0.500 1 2 3
i 1  51.055 4.330 3306.589 128.000 0.600 0.500 1 2 3
i 1  51.058 3.330 3429.157 256.000 0.300 0.500 1 2 3
i 1  52.885 3.670 4033.741 224.000 0.400 0.500 1 2 3
i 1  53.548 4.670 4751.125 96.000  0.550 0.500 1 2 3
i 1  54.231 4.000 3820.553 160.000 0.800 0.500 1 2 3
i 1  56.091 5.000 6393.656 64.000  0.500 0.500 1 2 3
i 1  56.450 3.000 6456.435 288.000 0.200 0.500 1 2 3
i 1  56.936 4.330 4975.650 128.000 0.600 0.500 1 2 3
e
</CsScore>
</CsoundSynthesizer>
