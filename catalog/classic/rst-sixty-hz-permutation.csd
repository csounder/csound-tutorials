<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-sixty-hz-permutation.csd: 60 Hz Permutation
; Dave Seidel. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giTblSz   init      1048577

; sine wave
giFn1     ftgen     1, 0, giTblSz, 10, 1

gkdiff    init      1

ga_bluemix_0_0 init      0
ga_bluemix_0_1 init      0
ga_bluemix_1_0 init      0
ga_bluemix_1_1 init      0
ga_bluesub_SubChannel1_0 init      0
ga_bluesub_SubChannel1_1 init      0
ga_bluesub_Master_0 init      0
ga_bluesub_Master_1 init      0

gk_blue_auto0 init      0
gk_blue_auto1 init      0
gk_blue_auto2 init      -25
gk_blue_auto3 init      0

          opcode    pan_equal_power, aa, ak

ain, kpan xin
kangl     =         1.57079633 * (kpan + 0.5)
          xout      ain*sin(kangl), ain*cos(kangl)

          endop

          instr     1          ; oscillator
idur      =         p3         ; duration
iamp      =         ampdb(p4)  ; amplitude
ifn       =         p5         ; function table number
ifreq     =         p6
ipan      =         p7         ; -1 to 1
irise     =         p8
ifall     =         p9

; print idur
; print iamp
; print ifreq
; print ipan

kenv      linen     iamp, irise, idur, ifall
aout      poscil3   kenv, ifreq, ifn

aLeft, aRight pan_equal_power aout, ipan
ga_bluemix_0_0 +=        aLeft
ga_bluemix_0_1 +=        aRight

          endin

          instr     2          ; binaural beater - gkdiff
idur      =         p3         ; duration
iamp      =         ampdb(p4)/2 ; amplitude
icent     =         p5         ; center frequency (Hz)
idiff     =         p6         ; difference (Hz)
itab      =         p7         ; function table number (waveform)
irise     =         p8         ; envelope rise time
ifall     =         p9         ; envelope fall time

; amplitude envelope
ke        linen     iamp, irise, idur, ifall

; determine pitches
kdiff     =         idiff * gkdiff
kp1       =         icent + (kdiff/2)
kp2       =         icent - (kdiff/2)

; printks "center=%f beat=%f => freq1=%f freq2=%f\\n", 1000, icent, idiff, kp1, kp2

; generate tones
asig1     poscil3   ke, kp1, itab
asig2     poscil3   ke, kp2, itab

; output
ga_bluemix_1_0 +=        asig1
ga_bluemix_1_1 +=        asig2

          endin

          instr     3          ; Blue Mixer Instrument
ktempdb   =         ampdb(gk_blue_auto0)
ga_bluemix_0_0 *=        ktempdb
ga_bluemix_0_1 *=        ktempdb
ga_bluesub_Master_0 +=        ga_bluemix_0_0
ga_bluesub_Master_1 +=        ga_bluemix_0_1
ktempdb   =         ampdb(gk_blue_auto1)
ga_bluemix_1_0 *=        ktempdb
ga_bluemix_1_1 *=        ktempdb
ga_bluesub_Master_0 +=        ga_bluemix_1_0
ga_bluesub_Master_1 +=        ga_bluemix_1_1
ktempdb   =         ampdb(gk_blue_auto3)
ga_bluesub_Master_0 *=        ktempdb
ga_bluesub_Master_1 *=        ktempdb
          outc      ga_bluesub_Master_0, ga_bluesub_Master_1
ga_bluemix_0_0 =         0
ga_bluemix_0_1 =         0
ga_bluemix_1_0 =         0
ga_bluemix_1_1 =         0
ga_bluesub_SubChannel1_0 =         0
ga_bluesub_SubChannel1_1 =         0
ga_bluesub_Master_0 =         0
ga_bluesub_Master_1 =         0

          endin
</CsInstruments>
<CsScore>
t 0 18

i 2 0.0  12 -12        60  0.46875    1         5        5
i 2 5.0  7  -16        180 0.375      1         5        5
i 2 5.0  7  -19        690 0.71875    1         5        5
i 2 5.0  7  -24        960 0.9375     1         5        5
i 1 10.0 2  -12.000000 1   390.000000 -0.500000 3.000000 4.000000
i 3 0    12
e
</CsScore>
</CsoundSynthesizer>
